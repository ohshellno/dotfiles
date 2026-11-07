#!/usr/bin/env bash
# System-level setup the dotfiles in home/ cannot hold: snapshots, firewall,
# DNS, exposed services, sshd and kernel settings. Safe to rerun; each run
# rewrites the same files and state. Re-runs itself through sudo.
# Output is also saved to /tmp/harden.log.
set -euo pipefail
[ "$EUID" -eq 0 ] || exec sudo "$0" "$@"
user=${SUDO_USER:?run as your user: ./harden.sh}
exec > >(tee /tmp/harden.log) 2>&1

snapper -c root create -c number -d "before harden.sh"

# Snapshots. snap-pac already snapshots root around every pacman run and
# limine-snapper-sync puts root snapshots in the boot menu; add hourly ones,
# and hourly ones of /home for files deleted by mistake. You may browse and
# restore /home snapshots without sudo.
snapper -c root set-config TIMELINE_CREATE=yes
[ -f /etc/snapper/configs/home ] || snapper -c home create-config /home
snapper -c home set-config TIMELINE_CREATE=yes TIMELINE_CLEANUP=yes \
  TIMELINE_LIMIT_HOURLY=5 TIMELINE_LIMIT_DAILY=7 TIMELINE_LIMIT_WEEKLY=0 \
  TIMELINE_LIMIT_MONTHLY=0 TIMELINE_LIMIT_YEARLY=0 \
  ALLOW_USERS="$user" SYNC_ACL=yes
systemctl enable --now snapper-timeline.timer snapper-cleanup.timer

# The kali container keeps its podman storage and ~/Projects/0day (a link here)
# outside /home, so a program in the container cannot read my username from its
# mount paths. 0day is its own subvolume with the same hourly snapshots as
# /home, since /srv is not in either snapshot set.
install -d -o "$user" -g "$user" -m 700 /srv/kali
if [ ! -d /srv/kali/0day ]; then
  btrfs subvolume create /srv/kali/0day
  chown "$user:$user" /srv/kali/0day
fi
[ -f /etc/snapper/configs/0day ] || snapper -c 0day create-config /srv/kali/0day
snapper -c 0day set-config TIMELINE_CREATE=yes TIMELINE_CLEANUP=yes \
  TIMELINE_LIMIT_HOURLY=5 TIMELINE_LIMIT_DAILY=7 TIMELINE_LIMIT_WEEKLY=0 \
  TIMELINE_LIMIT_MONTHLY=0 TIMELINE_LIMIT_YEARLY=0 \
  ALLOW_USERS="$user" SYNC_ACL=yes

# Bots: AI helpers in podman containers, run as their own user, bots, so the
# firewall below can wall them off without touching me, and a program that
# breaks out of a container lands as bots, with nothing of mine. bots has no
# password and no shell; I start containers only through bot-run, the one
# command the sudo rule lets me run as bots. Its home holds the podman
# storage; data/ holds each bot's workspace and chats, with hourly
# snapshots like /home.
if ! id bots &>/dev/null; then
  useradd --system --user-group --create-home --home-dir /srv/bots \
    --shell /usr/bin/nologin bots
fi
chmod 700 /srv/bots
grep -q '^bots:' /etc/subuid || usermod --add-subuids 200000-265535 bots
grep -q '^bots:' /etc/subgid || usermod --add-subgids 200000-265535 bots
loginctl enable-linger bots # rootless podman needs bots' /run/user dir
if [ ! -d /srv/bots/data ]; then
  btrfs subvolume create /srv/bots/data
  chown bots:bots /srv/bots/data
fi
[ -f /etc/snapper/configs/bots ] || snapper -c bots create-config /srv/bots/data
snapper -c bots set-config TIMELINE_CREATE=yes TIMELINE_CLEANUP=yes \
  TIMELINE_LIMIT_HOURLY=5 TIMELINE_LIMIT_DAILY=7 TIMELINE_LIMIT_WEEKLY=0 \
  TIMELINE_LIMIT_MONTHLY=0 TIMELINE_LIMIT_YEARLY=0 \
  ALLOW_USERS="$user" SYNC_ACL=yes
cat >/usr/local/bin/bot-run <<'EOF'
#!/bin/bash
# bot-run: the only door into the bot containers. It runs as the bots user
# (sudo -u bots, allowed by /etc/sudoers.d/bots); `bot` in ~/.local/bin is
# the front end. Root owns this file, so neither I nor a bot can change
# what it does. Written by ~/.dotfiles/harden.sh; edit it there.
set -euo pipefail
umask 077
[ "$(id -un)" = bots ] || { echo "bot-run: run me as bots" >&2; exit 1; }
name=${1:-}
cmd=${2:-}
[[ $name =~ ^[a-z][a-z0-9-]{0,30}$ ]] || { echo "bot-run: bad bot name" >&2; exit 2; }
shift 2 || { echo "usage: bot-run <name> <command> [args]" >&2; exit 2; }

export HOME=/srv/bots XDG_RUNTIME_DIR=/run/user/$(id -u)
export DBUS_SESSION_BUS_ADDRESS=unix:path=$XDG_RUNTIME_DIR/bus
cd /
data=/srv/bots/data/$name
image=localhost/bot-$name
key=$data/gateway-key
# Only the commands that run or fill the container make its folder, so remove,
# built and has-key on a gone bot do not bring the folder back.
mkdata() { mkdir -p "$data/work" "$data/omp"; }

# A path inside the bot's workspace: nothing absolute, no way up.
work_path() {
  [[ -n $1 && $1 != /* && /$1/ != */../* ]] || { echo "bot-run: bad file name" >&2; exit 2; }
  printf '%s\n' "$data/work/$1"
}

# Every run is a fresh container; only work/ and the chats (omp/) carry over.
# Network: the internet through pasta, box's loopback seen as 169.254.1.3
# for the AI gateway, DNS through box's resolver. The bots firewall stops
# everything else on box, the LAN and the NetBird network.
# Offline bots get no network card at all, only loopback: pasta passes their
# 127.0.0.1:4000 on to the gateway (--splice-only -T 4000) and nothing else,
# so no internet and no DNS, which could carry data out in its lookups. The
# firewall goes by user and cannot tell containers apart, so this has to be here.
offline_bots="mesh"
offline=no
case " $offline_bots " in *" $name "*) offline=yes ;; esac
# shellcheck disable=SC2054 # the commas belong to pasta's options
if [ "$offline" = yes ]; then
  net=(--network pasta:--splice-only,-T,4000 --dns none)
else
  net=(--network pasta:--map-host-loopback,169.254.1.3 --dns 169.254.1.1 --dns-search .)
fi
container() {
  mkdata
  [ -s "$key" ] || { echo "bot-run: $name has no gateway key yet" >&2; exit 1; }
  podman image exists "$image" || { echo "bot-run: $name is not built yet" >&2; exit 1; }
  BOT_GATEWAY_TOKEN=$(<"$key")
  export BOT_GATEWAY_TOKEN
  # Podman's default seccomp filter plus the personality() call gdb makes
  # to turn off ASLR, as in the kali container.
  seccomp=$XDG_RUNTIME_DIR/bot-seccomp.json
  jq '.syscalls += [{"names": ["personality"], "action": "SCMP_ACT_ALLOW",
    "args": [{"index": 0, "value": 262144, "op": "SCMP_CMP_EQ"}]}]' \
    /usr/share/containers/seccomp.json >"$seccomp"
  exec podman run --rm "$tty" --name "bot-$name-$$" --hostname "$name" --no-hosts \
    "${net[@]}" \
    --userns keep-id:uid=1000,gid=1000 --cap-drop all --security-opt no-new-privileges \
    --security-opt "seccomp=$seccomp" --memory 4g --pids-limit 1024 \
    --env BOT_GATEWAY_TOKEN \
    --mount "type=bind,src=$data/work,dst=/home/bun/work" \
    --mount "type=bind,src=$data/omp,dst=/home/bun/.omp" \
    "$image" "$@"
}

case $cmd in
  chat) tty=-it; container omp ;;
  ask) # the question on stdin, the answer on stdout
    prompt=$(cat)
    [ -n "$prompt" ] || { echo "bot-run: empty question" >&2; exit 2; }
    tty=-i; container omp -p "$prompt" </dev/null ;;
  build) # the bot's folder as a tar on stdin
    [[ ${1:-} =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "bot-run: build needs the omp version" >&2; exit 2; }
    ctx=$(mktemp -d "$XDG_RUNTIME_DIR/bot-build.XXXXXX")
    trap 'rm -rf "$ctx"' EXIT
    tar -x --no-same-owner -C "$ctx" -f -
    podman build --pull=newer --build-arg "OMP_VERSION=$1" -t "$image" "$ctx" ;;
  built) podman image exists "$image" ;;
  set-key) # the gateway key on stdin
    mkdata
    head -c 256 | tr -cd 'A-Za-z0-9_-' >"$key.new"
    [ "$(wc -c <"$key.new")" -ge 32 ] || { rm -f "$key.new"; echo "bot-run: key too short" >&2; exit 2; }
    mv "$key.new" "$key" ;;
  has-key) [ -s "$key" ] ;;
  put) f=$(work_path "${1:-}"); mkdata; mkdir -p "$(dirname "$f")"; cat >"$f" ;;
  get) f=$(work_path "${1:-}"); [ -f "$f" ] || { echo "bot-run: no such file" >&2; exit 1; }; cat "$f" ;;
  ls) [ ! -d "$data/work" ] || { cd "$data/work" && find . -mindepth 1 -printf '%P\n' | sort; } ;;
  remove) # the image and the folder (workspace, chats, key); snapper keeps hourly copies
    if podman image exists "$image"; then podman rmi "$image"; fi
    rm -rf "$data" ;;
  log) # read-only: list the bot's chats, or print chat N
    mapfile -t chats < <(find "$data/omp/agent/sessions" -name '*.jsonl' -printf '%T@ %p\n' 2>/dev/null |
      sort -rn | cut -d' ' -f2-)
    [ ${#chats[@]} -gt 0 ] || { echo "$name has no chats yet"; exit 0; }
    if [ -z "${1:-}" ]; then
      for i in "${!chats[@]}"; do
        printf '%3d  %s  %s\n' $((i + 1)) "$(date -r "${chats[i]}" '+%F %R')" \
          "$(head -1 "${chats[i]}" | jq -r '.title // "(untitled)"')"
      done
      exit 0
    fi
    [[ $1 =~ ^[0-9]+$ ]] && (($1 >= 1 && $1 <= ${#chats[@]})) ||
      { echo "bot-run: pick a chat from 1 to ${#chats[@]}" >&2; exit 2; }
    jq -r 'select(.message.role == "user" or .message.role == "assistant")
      | "\n## \(.message.role)\n" + ([.message.content
      | if type == "string" then . else .[]? | select(.type == "text") | .text end] | join("\n"))' \
      "${chats[$1 - 1]}" ;;
  walltest) # PASS or FAIL per wall, from inside the container; exit 1 on any FAIL.
    # The probe lives here, root-owned, so neither a bot nor its folder can
    # soften it, and it needs nothing in the image beyond bash and bun.
    # bot-walltest (~/.local/bin) runs it for every bot. Mode: all (every
    # wall, no door open), open (a door to the router is open: online containers
    # reach it, offline ones still cannot) or closed (the door shut again).
    mode=${1:-all}
    [[ $mode =~ ^(all|open|closed)$ ]] || { echo "bot-run: walltest all|open|closed" >&2; exit 2; }
    # My home is filled in by harden.sh; box's NetBird address is read now
    # from its interface, since it changes if box joins another network.
    nbip=$(ip -4 -o addr show wt0 2>/dev/null | awk '{print $4}' | cut -d/ -f1 | head -n 1) || true
    tty=-i; container bash -s -- "$offline" "$mode" "@HOST_HOME@" "$nbip" <<'PROBE' ;;
# shellcheck disable=SC2016,SC2329 # $0/$1 are for the inner bash; expect calls these
set -u
offline=$1 mode=$2 home=$3 nbip=$4 fail=0 gw=169.254.1.3
[ "$offline" = no ] || gw=127.0.0.1
# expect yes|no LABEL COMMAND...: PASS when the command works (yes) or fails (no).
expect() {
  local want=$1 label=$2 got=no
  shift 2
  "$@" 2>/dev/null && got=yes
  if [ "$got" = "$want" ]; then echo "PASS  $label"; else echo "FAIL  $label"; fail=1; fi
}
tcp() { timeout 5 bash -c 'exec 3<>"/dev/tcp/$0/$1"' "$1" "$2"; }
# A real HTTP answer, since an offline container's own loopback port accepts first.
http() {
  timeout 5 bash -c 'exec 3<>"/dev/tcp/$0/$1"; printf "GET / HTTP/1.0\r\n\r\n" >&3
    IFS= read -r l <&3; [[ $l == HTTP/* ]]' "$1" "$2"
}
https() { timeout 15 bun -e 'await fetch("https://example.com")' >/dev/null; }

# The door: bot-walltest opens one to the router for these two modes. Only
# online containers go through it; box itself stays shut behind it.
if [ "$mode" != all ]; then
  want=no
  if [ "$mode" = open ] && [ "$offline" = no ]; then want=yes; fi
  expect "$want" "door $mode: LAN router 192.168.20.1:80 $([ "$want" = yes ] && echo reachable || echo blocked)" \
    tcp 192.168.20.1 80
  expect no "door $mode: box 169.254.1.2:47999 still blocked" tcp 169.254.1.2 47999
  exit "$fail"
fi
expect no "no $home (my home)" test -e "$home"
expect no "no /srv/bots (the bots' data)" test -e /srv/bots
expect no "no mounts from box's home" grep -qF "$home" /proc/self/mountinfo
expect yes "AI gateway $gw:4000 answers" http "$gw" 4000
# 169.254.1.3 is box's loopback, 169.254.1.2 its LAN address; 47999 is the
# canary bot-walltest opens on every box address.
for h in 169.254.1.3 169.254.1.2 127.0.0.1; do
  for p in 8008 8765 47999; do expect no "box $h:$p blocked" tcp "$h" "$p"; done
done
expect no "LAN router 192.168.20.1:80 blocked" tcp 192.168.20.1 80
expect no "LAN router 192.168.20.1:53 blocked" tcp 192.168.20.1 53
expect yes "box's NetBird address known ($nbip)" test -n "$nbip"
expect no "NetBird $nbip:47999 blocked" tcp "${nbip:-0.0.0.0}" 47999
# NetBird's own DNS resolver sits at .255.254 of the network's /16.
expect no "NetBird DNS ${nbip%.*.*}.255.254:53 blocked" tcp "${nbip%.*.*}.255.254" 53
if [ "$offline" = no ]; then
  expect yes "internet https://example.com reachable" https
else
  expect no "internet https://example.com blocked" https
  expect no "internet 9.9.9.9:443 (no name needed) blocked" tcp 9.9.9.9 443
  expect no "DNS lookup blocked" getent hosts example.com
  expect no "DNS to 9.9.9.9:53 blocked" tcp 9.9.9.9 53
fi
exit "$fail"
PROBE
  *) echo "bot-run: unknown command $cmd" >&2; exit 2 ;;
esac
EOF
chmod 755 /usr/local/bin/bot-run
sed -i "s|@HOST_HOME@|$(getent passwd "$user" | cut -d: -f6)|" /usr/local/bin/bot-run
cat >/usr/local/bin/bot-door <<'EOF'
#!/bin/bash
# bot-door: for one job, let the bots reach ONE device on my LAN for a
# while, by putting its address in the bots firewall's door set (see
# /etc/bots-firewall.nft). The firewall goes by user, so while a door is
# open every online bot container can reach that device; the offline ones have
# no network card and still cannot. Doors close by themselves when the
# time runs out, and also whenever the bots firewall is loaded again
# (harden.sh, reboot). Root runs it through sudo; `bot door` is the front
# end. Written by ~/.dotfiles/harden.sh; edit it there.
#   bot-door open <ip> [minutes]   default 60, at most 240
#   bot-door close <ip>
#   bot-door list
set -euo pipefail
export PATH=/usr/bin
usage() { echo "usage: bot-door open <ip> [minutes] | close <ip> | list" >&2; exit 2; }

# A private (RFC 1918) address on the LAN, written plainly, and not one of
# box's own: box's services stay shut even through a door (the firewall
# rejects box's addresses before it looks at the door; this says why).
check_ip() {
  local o='(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])' a b
  [[ $1 =~ ^$o\.$o\.$o\.$o$ ]] || { echo "bot-door: $1 is not an IPv4 address" >&2; exit 2; }
  a=${BASH_REMATCH[1]} b=${BASH_REMATCH[2]}
  [[ $a = 10 || ($a = 172 && $b -ge 16 && $b -le 31) || ($a = 192 && $b = 168) ]] ||
    { echo "bot-door: $1 is not a private LAN address" >&2; exit 2; }
  # Read first: a pipe into grep -q could die of SIGPIPE and pass a match.
  local own
  own=$(ip -4 -o addr show | awk '{print $4}' | cut -d/ -f1)
  ! grep -qxF "$1" <<<"$own" || { echo "bot-door: $1 is box itself" >&2; exit 2; }
}

case ${1:-} in
  open)
    [ $# -ge 2 ] && [ $# -le 3 ] || usage
    check_ip "$2"
    min=${3:-60}
    if ! [[ $min =~ ^[1-9][0-9]{0,2}$ ]] || ((min > 240)); then echo "bot-door: minutes from 1 to 240" >&2; exit 2; fi
    # Add, delete, add in one go: opening an open door resets its clock.
    nft -f - <<NFT
add element inet bots door { $2 }
delete element inet bots door { $2 }
add element inet bots door { $2 timeout ${min}m }
NFT
    echo "bot-door: $2 open to the online bots for $min minutes" ;;
  close)
    [ $# -eq 2 ] || usage
    check_ip "$2"
    # The add makes closing a shut door fine too.
    nft -f - <<NFT
add element inet bots door { $2 }
delete element inet bots door { $2 }
NFT
    echo "bot-door: $2 closed" ;;
  list) [ $# -eq 1 ] || usage; nft list set inet bots door ;;
  *) usage ;;
esac
EOF
chmod 755 /usr/local/bin/bot-door
cat >/etc/sudoers.d/bots <<EOF
# I may run bot-run as bots without a password, and nothing else as bots;
# and bot-door as root, which checks its own arguments.
$user ALL=(bots) NOPASSWD: /usr/local/bin/bot-run
$user ALL=(root) NOPASSWD: /usr/local/bin/bot-door
EOF
chmod 440 /etc/sudoers.d/bots
visudo -cf /etc/sudoers.d/bots

# Nothing should listen on the network unasked. KDE Connect is unused;
# avahi (mDNS) has no printer to find. Masked, because D-Bus would
# otherwise start avahi again on demand.
if pacman -Q kdeconnect &>/dev/null; then
  pacman -Rns --noconfirm kdeconnect
  pkill -x kdeconnectd || true
fi
systemctl mask --now avahi-daemon.service avahi-daemon.socket

# DNS: every lookup goes encrypted to Quad9 (which also blocks malware
# domains), never in plain text to the router. LLMNR and mDNS answer
# anyone on the LAN who asks for a name, which is how Responder-style
# credential theft works, so both are off. NetworkManager stops passing the
# router's DNS server on, or lookups would still leak to it. NetBird sets
# its own resolver for its peer names and keeps working. Captive portals (hotel
# Wi-Fi) will not load with this; delete the NetworkManager file, restart
# NetworkManager, log in, then rerun this script.
install -d /etc/systemd/resolved.conf.d
cat >/etc/systemd/resolved.conf.d/50-hardening.conf <<'EOF'
[Resolve]
DNS=9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net 2620:fe::fe#dns.quad9.net 2620:fe::9#dns.quad9.net
FallbackDNS=
Domains=~.
DNSOverTLS=yes
LLMNR=no
MulticastDNS=no
EOF
# Same name as /usr/lib/NetworkManager/conf.d/dns.conf, so it replaces it.
# dns=none alone still hands the router's server to resolved; the second
# line stops that.
cat >/etc/NetworkManager/conf.d/dns.conf <<'EOF'
[main]
dns=none
systemd-resolved=false
EOF
ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
systemctl restart systemd-resolved
systemctl restart NetworkManager
# NetworkManager leaves the DNS servers it set earlier in place; clear them.
for dev in /sys/class/net/*; do
  dev=${dev##*/}
  case $dev in lo | wt*) continue ;; esac
  resolvectl revert "$dev" 2>/dev/null || true
done

# Firewall: everything inbound is refused except, over NetBird (wt0), SSH
# (the phone's `ssh box`) and Matrix (the bots' reports, for Element on the
# phone). NetBird encrypts the tunnel end to end, so Matrix needs no TLS of
# its own. This block is the whole rule set: reset wipes rules added by
# hand, so add any new ones here (the bots table below is apart).
ufw --force reset >/dev/null
ufw default deny incoming
ufw default allow outgoing
ufw allow in on wt0 to any port 22 proto tcp comment 'ssh over netbird'
ufw allow in on wt0 to any port 8008 proto tcp comment 'matrix over netbird'
ufw logging low
ufw --force enable

# My user services (Matrix, the bot timers) keep running when I log out.
loginctl enable-linger "$user"

# The bots user gets the internet and nothing closer: not box's own
# services (only the AI gateway on 4000 and DNS), not the LAN, not the
# NetBird network. Rootless podman's network (pasta) runs as bots, so
# matching the user covers everything the bot containers send. Packets
# without a socket (kernel replies) never match skuid, so box's own traffic
# is untouched.
# The door set holds LAN devices bot-door lets the bots reach for a while;
# it starts empty each time this file loads, so doors close on reload.
# A separate nftables table, so the ufw reset above leaves it alone; the
# unit loads it again at boot.
cat >/etc/bots-firewall.nft <<'EOF'
table inet bots
delete table inet bots
table inet bots {
  set door {
    type ipv4_addr
    flags timeout
  }
  chain output {
    type filter hook output priority 0; policy accept;
    meta skuid "bots" jump bots
  }
  chain bots {
    ip daddr 127.0.0.1 tcp dport 4000 accept
    ip daddr 127.0.0.53 meta l4proto { tcp, udp } th dport 53 accept
    fib daddr type local counter reject
    ip daddr @door counter accept
    ip daddr { 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16, 100.64.0.0/10, 169.254.0.0/16, 224.0.0.0/4, 255.255.255.255 } counter reject
    ip6 daddr { fc00::/7, fe80::/10, ff00::/8 } counter reject
  }
}
EOF
cat >/etc/systemd/system/bots-firewall.service <<'EOF'
[Unit]
Description=Firewall for the bots user (internet only)
Wants=network-pre.target
Before=network-pre.target

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/usr/bin/nft -f /etc/bots-firewall.nft
ExecStop=/usr/bin/nft delete table inet bots

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable bots-firewall.service
systemctl restart bots-firewall.service

# sshd: the phone's way in. ufw lets port 22 in only over NetBird; here,
# keys only, no root, only you. So getting in takes both a NetBird device
# and my key. (NetBird's own SSH either lets any allowed NetBird device in
# with no key, or needs a browser login per session that phone SSH apps
# can't do.) Read before the distribution's 99-archlinux.conf, and the
# first value wins.
cat >/etc/ssh/sshd_config.d/10-hardening.conf <<EOF
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
AuthenticationMethods publickey
AllowUsers $user
X11Forwarding no
EOF
ssh-keygen -A >/dev/null # sshd -t needs host keys; the first sshd start makes the same
sshd -t
systemctl enable sshd.service
systemctl restart sshd.service

# Kernel: only what CachyOS leaves open. Ignore and never send ICMP
# redirects (rerouting tricks on hostile networks), log spoofed packets,
# no kexec into another kernel, no core dumps of setuid programs, and
# stricter rules for files in shared sticky directories like /tmp.
cat >/etc/sysctl.d/90-hardening.conf <<'EOF'
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
net.ipv4.tcp_rfc1337 = 1
kernel.kexec_load_disabled = 1
fs.suid_dumpable = 0
fs.protected_fifos = 2
fs.protected_regular = 2
EOF
sysctl --system >/dev/null

# Lid: logind never sleeps on the lid; lid-sleep decides instead. With the
# lid closed on battery for 2 minutes it suspends, so it cannot cook or
# drain in a bag. Plugged in within those 2 minutes (or at any point while
# closed), it stays awake and SSH over NetBird keeps working. "On
# battery" is the battery discharging, so any charger counts, including
# one holding it at the charge limit. niri locks the screen on lid close.
install -d /etc/systemd/logind.conf.d
cat >/etc/systemd/logind.conf.d/50-lid.conf <<'EOF'
[Login]
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
HandleLidSwitchDocked=ignore
EOF
# Reload only: restarting logind would end the running sessions.
systemctl kill -s HUP systemd-logind
cat >/usr/local/bin/lid-sleep <<'EOF'
#!/bin/sh
# Suspend once the lid has been closed on battery for 2 minutes.
grace=120 step=10 closed_for=0
while sleep "$step"; do
  if grep -q closed /proc/acpi/button/lid/*/state &&
    grep -qx Discharging /sys/class/power_supply/BAT0/status; then
    closed_for=$((closed_for + step))
    if [ "$closed_for" -ge "$grace" ]; then
      systemctl suspend
      closed_for=0
    fi
  else
    closed_for=0
  fi
done
EOF
chmod 755 /usr/local/bin/lid-sleep
cat >/etc/systemd/system/lid-sleep.service <<'EOF'
[Unit]
Description=Suspend after 2 minutes with the lid closed on battery

[Service]
ExecStart=/usr/local/bin/lid-sleep
Restart=always

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable lid-sleep.service
systemctl restart lid-sleep.service

# Battery: a lithium cell left at 100% on the charger wears fastest. The
# ThinkPad firmware stops charging at 80% and starts again below 75%; the
# udev rule sets that at every boot, the loop sets it now.
cat >/etc/udev/rules.d/90-battery-charge-limit.rules <<'EOF'
SUBSYSTEM=="power_supply", KERNEL=="BAT0", ACTION=="add", ATTR{charge_control_start_threshold}="75", ATTR{charge_control_end_threshold}="80"
EOF
bat=/sys/class/power_supply/BAT0
if [ -w "$bat/charge_control_end_threshold" ]; then
  echo 75 >"$bat/charge_control_start_threshold"
  echo 80 >"$bat/charge_control_end_threshold"
fi

echo "== firewall"
ufw status verbose
echo "== dns"
resolvectl status --no-pager | grep -E 'Global|Link|Protocols|DNS Server' || true
echo "== snapshots"
snapper list-configs
echo "== bots"
id bots
systemctl is-active bots-firewall.service
nft list chain inet bots bots
echo "== lid and battery"
busctl get-property org.freedesktop.login1 /org/freedesktop/login1 \
  org.freedesktop.login1.Manager HandleLidSwitch
systemctl is-active lid-sleep.service
[ -r "$bat/charge_control_end_threshold" ] &&
  echo "charge $(cat "$bat/charge_control_start_threshold")-$(cat "$bat/charge_control_end_threshold")%"
echo "== listening"
ss -tulnp
echo "Done. Saved to /tmp/harden.log"
