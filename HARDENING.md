# Hardening backlog

What's done, parked and still open from the hardening review (started
2026-11-02). Each item says why it matters. We talk an item through before
changing anything.

## 1. SSH key passphrase (parked)

`~/.ssh/id_ed25519` has no passphrase, so any process running as me can copy
it and use it forever. It is "Box, BTW" on GitHub, but nothing uses it yet:
git pushes over HTTPS with the `gh` token (scopes `repo`, `admin:public_key`,
`gist`, `read:org`), which any process can read from the unlocked keyring.
`admin:public_key` lets a stolen token add its own SSH key to the account.

Plan: passphrase plus `ssh-agent` loaded once per login (`AddKeysToAgent yes`
in a stowed `~/.ssh/config`), switch git to SSH, drop `admin:public_key`
(`gh auth refresh -r admin:public_key`), remove stale GitHub keys.

Open: which of Tiny, Tee, mama, papa are still in use, and whether the March
"Box" key is from the old NixOS install. YubiKey (`ed25519-sk`) later.

## 2. Idle lock (done, uncommitted)

In `home/.config/noctalia/config.toml` and `home/.config/niri/config.kdl`:
lock at 5 min idle, screen off 30 s later, sleep at 15 min idle on battery
only, caffeine button in the bar and on `Mod+Alt+C`. The old idle entries
never worked (`noctalia:session lock` was run as a shell command). Removed the
`[bar.main]` copy in `~/.local/state/noctalia/settings.toml` that overrode the
dotfiles; rearranging the bar in Noctalia's Settings window brings it back.

Check at the laptop: the coffee button and its popup, `Mod+Alt+C`, the lock
after 5 min, and whether caffeine resets after a reboot. `Super+Alt+L`
(hyprlock, kept) is the same chord as `Mod+Alt+L` (move column right); see
which one wins. hyprlock has no config in the repo.

Parked: battery sleep checks the charger only once, at 15 min. Proposed fix:
`home/.local/bin/idle-battery-sleep` loops every 30 s while Noctalia reports
the session locked, and `resume_command` kills it.

## 3. Secure Boot (blocked on a BIOS check)

`/boot` is unencrypted, so someone with a few minutes alone with the laptop
could swap the initramfs and record the LUKS password. Plan: a separate
one-time `secureboot.sh` with sbctl, our keys enrolled with Microsoft's
(`--microsoft`), `ENABLE_ENROLL_LIMINE_CONFIG=yes`, `limine-enroll-config`,
`limine-update`, fwupd's EFI helper signed. Never hand-edit hashes in
`limine.conf`. Then turn Secure Boot on and set a BIOS supervisor password,
stored encrypted on the USB stick and on paper at home.

Recovery if Limine panics: BIOS, turn Secure Boot off, boot, rerun
enrollment, turn it back on.

Blocked: this is an ex-company laptop. Check in the BIOS (F1) whether a
supervisor password is already set, and note the Secure Boot page's options
without changing them. Leave AMT alone.

Also in the script: delete firmware boot entries whose partition no longer
exists (today `Boot0000`-`Boot000A`; keep `Boot000B` and the Lenovo
built-ins). Afterwards confirm that lockdown is still `none` and
`sig_enforce=N` (VirtualBox/VMware modules need both) and that a snapshot
entry boots. Later: TPM2 + PIN LUKS unlock.

## 4. Kali container (done)

Not distrobox: it shares the whole `$HOME` by design, so its tools could
read `~/.ssh` and tokens. `kali` is a rootless podman container that only
mounts `pwn/`, drops all capabilities, has no network unless `--net`, and
hides box's hostname, LAN IP and NetBird name. Its storage and 0day live
in `/srv/kali` (made by `harden.sh`), so mount paths in the container don't show
my username. Still visible: the disk's LUKS ID, which only a VM would hide.

## 5. AI agents (open)

Agents run as me, and all outgoing traffic is allowed. Options: OpenSnitch
(asks per program before it connects out) or sandboxing risky jobs in
bubblewrap or podman with only the project mounted.

## 6. Off-device backups (open)

Snapper snapshots live on the same SSD. Use restic or kopia, encrypted, to a
NetBird peer or B2/S3 on a timer. Include `~/.omp/agent/memories/`; it is
not in the dotfiles.

## 7. NetBird (open, dashboard)

Replace the default policy, which lets every peer reach every other, with
one that lets only my phone reach box on SSH (22) and Matrix (8008). Today
a compromised peer or NetBird account means a path to box's SSH.

## 8. Smaller items (open)

- Wi-Fi MAC privacy: `wifi.cloned-mac-address=stable` in `harden.sh`.
- `arch-audit` at the end of `up`.
- Fingerprint reader (`138a:0097`) through `python-validity`, for the lock
  screen only.
- Drop the `nopasswdlogin` group (unused by ly today).
- VMs: KVM/QEMU if needed; Secure Boot does not affect it.

Skipped: USBGuard (too much friction with phones and boards), AppArmor.

## Agent memory (in progress)

Mnemopi backend with `per-project-tagged` scoping, autolearn, and a cheap
`memory` model role. `AGENTS.md` stays the reviewed, git-tracked layer;
lasting facts get proposed there. The memory database is sensitive: never
commit it, and back it up.
