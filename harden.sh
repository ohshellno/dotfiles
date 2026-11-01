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
# router's DNS server on, or lookups would still leak to it. Tailscale's
# MagicDNS sets its own servers and keeps working. Captive portals (hotel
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
  case $dev in lo | tailscale*) continue ;; esac
  resolvectl revert "$dev" 2>/dev/null || true
done

# Firewall: everything inbound is refused except SSH over Tailscale (the
# phone's `ssh box`). This block is the whole rule set: reset wipes rules
# added by hand, so add any new ones here.
ufw --force reset >/dev/null
ufw default deny incoming
ufw default allow outgoing
ufw allow in on tailscale0 to any port 22 proto tcp comment 'ssh from tailnet'
ufw logging low
ufw --force enable

# sshd is not enabled, but if it ever runs: keys only, no root, only you.
# Read before the distribution's 99-archlinux.conf, and the first value wins.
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

echo "== firewall"
ufw status verbose
echo "== dns"
resolvectl status --no-pager | grep -E 'Global|Link|Protocols|DNS Server' || true
echo "== snapshots"
snapper list-configs
echo "== listening"
ss -tulnp
echo "Done. Saved to /tmp/harden.log"
