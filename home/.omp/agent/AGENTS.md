# ohshellno's laptop

This is `box`, my IT, AI and security workbench. Experiment freely, but
keep it recoverable. Talk to me casually and straight, and tell me why a
security change matters, not just what it does.

## The system

- CachyOS (Arch), Limine boot menu, LUKS-encrypted btrfs with snapper.
- niri compositor, Noctalia shell, ly login on tty1, zsh, herdr as the
  terminal multiplexer, Neovim with lazy.nvim.
- Packages come from paru (repos and AUR). `up` updates the system.
- Network: ufw refuses everything inbound except SSH and Matrix on NetBird
  (`wt0`). DNS goes only to Quad9 over TLS. Remote access is SSH over
  NetBird.
- ThinkPad X1 Yoga 2nd gen. Lid closed: locked, panel off. On the charger
  it stays awake for SSH; after 2 minutes closed on battery it sleeps
  (`lid-sleep.service`). The battery charges only between 75% and 80%.

## ~/.dotfiles is the source of truth

- Everything under `home/` is linked into `~` file by file with GNU Stow.
  Edit configs in the repo; anything not in the repo is lost on reflash.
- A new package goes in `packages.txt`.
- System config outside `~` goes in `harden.sh`, which reruns to the same
  state. It resets the firewall each run, so new firewall rules go there
  too.
- Commit subjects are imperative and sentence case; the body says why.

## Snapshots

Before risky system changes, have me take a snapshot first:
`snap "before X"`. Rollback is from the Limine boot menu.

Hard rules (security limits, secrets, sudo) live in `RULES.md` next to
this file, so helper agents get them too.
