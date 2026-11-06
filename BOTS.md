# Bot team on box (lab)

Built on the bot system: `bot` (~/.local/bin), `bot-run` and the bots
firewall (harden.sh), the omp auth gateway, folders in
~/.dotfiles/home/.config/bots/<name>.

## Team

- Main: the omp session. Plans, briefs, reviews, reports. AI and future
  tech. Explains just enough to keep work moving; for depth it asks Guru
  (`bot ask guru`) and passes on the short answer. Proposes a new expert
  when one is needed.
- Guru, the one teacher, container `guru` (internet): every topic, Dewey style,
  never writes his 0day code. Owns ~/work/progress.md; reads the 0day
  syllabus and learning facts that guru-facts hands it before every chat.
  Coaches kali work on practice targets; home-network and box output goes
  to the offline Mesh instead. No timers: he goes to it.
- Mesh, network expert, two containers, no teaching:
  - `mesh` (no internet, no DNS): daily watch over box-facts (updates,
    fixable bugs, failed units, listening ports, DNS, firewall, inbound
    attempts, home-LAN devices) and news facts; reads pasted home-network
    and box output over SSH and reports findings and fixes.
  - `mesh-web` (internet): network/security news; answers questions about
    its reports from Element. Never sees box's facts.
- Root, hardware expert, container `root` (internet), no teaching: kernel,
  embedded, C, devices. Device jobs through a timed door (`bot door <ip>`)
  to one LAN device.

## Flows

- 07:00 mesh-web news -> #mesh; CVE facts -> mesh.
- 07:15 root news -> #root.
- 07:30 mesh watch -> #mesh (tagged watch, hidden from mesh-web's chat).
- Daily runs post only truly major news; Sundays the roundup.
- Before every Guru chat (`bot guru`, `bot ask guru`, #guru): guru-facts
  puts the 0day SYLLABUS.md and learning facts (checkboxes, recent 0day
  commits, belts, bosses, trophy counts only) into Guru's in/.
- Bots never hold Matrix credentials; box posts their output.

## Matrix

Tuwunel in rootless podman, 127.0.0.1 only, federation and registration
off, phone reaches it over Tailscale (`tailscale serve`). Rooms: main,
mesh, root, guru. Not end-to-end encrypted: traffic rides Tailscale's
WireGuard plus HTTPS, the database sits on box's LUKS disk.

## Proof

`bot-walltest`: no box files, no box services but the gateway, no LAN,
no tailnet; mesh also no internet; the door opens to one device and
closes.
