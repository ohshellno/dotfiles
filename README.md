# Box on CachyOS

Box's NixOS look and tools as plain dotfiles. Everything under `home/` is
linked into `~` with GNU Stow, so editing a config edits this repo: commit
to keep it.

## Fresh install

1. Install CachyOS with full-disk encryption and Btrfs (snapshots on).
2. Run:

   ```sh
   git clone https://github.com/ohshellno/dotfiles ~/dotfiles
   ~/dotfiles/install.sh
   curl -fsSL https://claude.ai/install.sh | bash
   ```

   `install.sh` ends by listing any package it could not install.
3. Open `nvim` once so it installs its plugins, then run `:checkhealth`.
4. OMP: follow its upstream install instructions, then
   `omp plugin install github:ART1KZ/omp-grok-build`.

## Daily use

- `ai` opens the OMP herdr session, `aiclaude` a separate Claude one.
  From the phone: `ssh box`, then `ai`.
- `up` updates the system. `snap "before X"` takes a snapshot first;
  `snaps` lists them.
- `distrobox create -n kali -i docker.io/kalilinux/kali-rolling` for a Kali
  toolbox that cannot break the system.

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
