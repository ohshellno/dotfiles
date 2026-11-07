# Box on CachyOS

Box's NixOS look and tools as plain dotfiles. Everything under `home/` is
linked into `~` with GNU Stow, so editing a config edits this repo: commit
to keep it.

## Before wiping

Close omp, plug in a USB stick, then `~/.dotfiles/backup.sh
/run/media/$USER/<stick>`. It saves the 0day repo, omp's memory, sessions
and prompt history and Noctalia's bar layout into one file encrypted with a
passphrase you choose, and checks that it opens. Logins are not saved.

## Fresh install

1. NetBird dashboard (app.netbird.io, logged in with your GitHub): remove
   any old `box` peer so the name is free.
2. CachyOS installer: hostname `box`, your username, full-disk encryption,
   Btrfs with snapshots, the Limine boot loader, KDE Plasma (ly and niri
   replace its login and desktop). No automatic login.
3. Get the repo (it is private):

   ```sh
   sudo pacman -S --needed github-cli
   gh auth login
   gh repo clone ohshellno/dotfiles ~/.dotfiles
   ~/.dotfiles/install.sh
   ```

   `install.sh` asks for the sudo password once, installs the packages and
   tools, links the configs, prints a NetBird login link (log in, it
   waits), runs `harden.sh`, sets up Matrix (your Matrix password is
   printed once), builds the bot and kali containers and starts the bot
   services. It ends by listing anything it could not install.
4. With omp closed: `~/.dotfiles/restore.sh
   /run/media/$USER/<stick>/box-backup-….tar.gpg`. It renames the old user
   and GitHub account to the new ones throughout, and fails if any old name
   is left.
5. Start omp and log in again. Open `nvim` once so it installs its plugins,
   then run `:checkhealth`.
6. Phone: install the NetBird app and log in the same way, then in Element
   use the homeserver address and password `install.sh` printed in step 3.

## Daily use

- `ai` opens the OMP herdr session, `aiclaude` a separate Claude one.
  From the phone: `ssh box`, then `ai`.
- `up` updates the system. `snap "before X"` takes a snapshot first;
  `snaps` lists them.
- `kali` opens a throwaway Kali shell (podman) that only sees
  `~/Projects/0day/pwn`: no network unless `kali --net`, nothing that
  names box or me, wiped on exit. `kali --build` rebuilds it from
  `~/.config/kali/`.
- `harden.sh` holds the system setup outside `~`: hourly snapshots of `/`,
  `/home` and `/srv/kali/0day`, a firewall that only lets SSH and Matrix in
  over NetBird, DNS encrypted to Quad9, no LLMNR/mDNS/avahi/KDE Connect,
  key-only sshd and stricter kernel settings. It also keeps the laptop
  awake with the lid
  closed on the charger (screen locked and off, so SSH still works); closed
  on battery for 2 minutes it sleeps, so plugging in right after closing is
  fine. The battery charges only between 75% and 80%. Rerun it
  after changing it; it saves its output to `/tmp/harden.log`. To open a
  port, add it there: each run resets the firewall to what the script says.
  `snapper -c home list` works without sudo.
- Hotel or café Wi-Fi with a login page: DNS only goes to Quad9, so the page
  will not load. `sudo rm /etc/NetworkManager/conf.d/dns.conf && sudo
  systemctl restart NetworkManager`, log in, then rerun `harden.sh`.

## Notes

- Nothing of Neovim is lost: `home/.config/nvim` is the nvf configuration
  converted to lazy.nvim. `lua/nvf.lua` is the exact Lua nvf generated, with
  tool paths made plain; `lua/plugins.lua` lists every plugin. The first
  `nvim` start installs the plugins and treesitter parsers; run `:Lazy` and
  `:checkhealth` once to confirm.
- The fleet: no WireGuard, Nextcloud, fleet SSH aliases or rebuild helpers.
  This laptop stands alone.

## Archive

`archive/hyprland/` holds the earlier Hyprland setup (all `.bak` files), kept
for reference and not linked by `install.sh`.

Set your weather city in Noctalia after installing; it is left blank here.
