# Bot team on box (lab)

Built on the bot system: `bot` (~/.local/bin), `bot-run` and the bots
firewall (harden.sh), the omp auth gateway, folders in
~/.dotfiles/home/.config/bots/<name>.

## Team

- Main: the omp session. Plans, briefs, reviews, reports. AI and future
  tech. Proposes a new expert when one is needed.
- Mesh, network expert, two containers:
  - `mesh` (no internet, no DNS): daily watch over box-facts (updates,
    fixable bugs, failed units, listening ports, DNS, firewall, inbound
    attempts, home-LAN devices) and news facts; hack coaching over SSH.
  - `mesh-web` (internet): network/security news, teaching chat from
    Element. Never sees box's facts.
- Root, hardware expert, container `root` (internet): kernel, embedded, C,
  devices. Per job: "do it" (`bot door <ip>` opens a timed door to one LAN
  device) or "teach me". Tutor progress in ~/work/progress.md.

## Flows

- 07:00 mesh-web news -> #mesh; CVE facts -> mesh.
- 07:15 root news -> #root. Sundays 18:00 level note -> #root.
- 07:30 mesh watch -> #mesh (tagged watch, hidden from mesh-web's chat).
- Daily runs post only truly major news; Sundays the roundup.
- Bots never hold Matrix credentials; box posts their output.

## Matrix

Tuwunel in rootless podman, 127.0.0.1 only, federation and registration
off, phone reaches it over Tailscale (`tailscale serve`). Rooms: main,
mesh, root.

## Proof

`bot-walltest`: no box files, no box services but the gateway, no LAN,
no tailnet; mesh also no internet; the door opens to one device and
closes.
