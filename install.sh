#!/usr/bin/env bash
# Set up a CachyOS laptop from these dotfiles: packages, then links into ~.
# Safe to rerun. Files already in ~ that would be replaced move to
# ~/.dotfiles-backup first, so nothing is lost.
set -euo pipefail
cd "$(dirname "$0")"

# Ask for the password once, up front, and keep sudo alive while packages
# install; paru's own prompts would otherwise wait unseen behind the log.
sudo -v
while kill -0 "$$" 2>/dev/null; do sudo -n true; sleep 50; done &

command -v paru >/dev/null || sudo pacman -S --needed --noconfirm paru

log="$HOME/.dotfiles-install.log"
: > "$log"
mapfile -t pkgs < <(grep -v '^\s*#' packages.txt | tr -s ' \t' '\n' | grep .)
failed=()
for i in "${!pkgs[@]}"; do
  pkg=${pkgs[$i]}
  printf '[%d/%d] %s ... ' "$((i + 1))" "${#pkgs[@]}" "$pkg"
  if paru -S --needed --noconfirm --skipreview "$pkg" >>"$log" 2>&1 </dev/null; then
    echo ok
  else
    echo failed
    failed+=("$pkg")
  fi
done

# Link files, never whole folders, so anything an app or installer creates
# lands in ~ and not in this repository. Undo links from earlier runs first;
# files written into a linked folder back then move out to their real place.
stow --delete --target="$HOME" home 2>/dev/null || true
git ls-files -z --others --exclude-standard home | while IFS= read -r -d '' file; do
  dest="$HOME/${file#home/}"
  mkdir -p "$(dirname "$dest")"
  mv "$file" "$dest"
done

backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
while IFS= read -r -d '' file; do
  rel=${file#home/}
  target="$HOME/$rel"
  # Through a linked folder the target already is this file; leave it.
  [ "$(realpath -m "$target")" = "$(realpath -m "$file")" ] && continue
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mkdir -p "$backup/$(dirname "$rel")"
    mv "$target" "$backup/$rel"
  fi
done < <(find home -type f -print0)
stow --no-folding --restow --target="$HOME" home

# Tools that are not packaged: Claude Code and herdr from their own
# installers, OMP from npm through bun (it lands in ~/.bun/bin, which .zshrc
# puts on PATH).
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
command -v herdr >/dev/null || curl -fsSL https://herdr.dev/install.sh | sh
command -v omp >/dev/null || bun install -g @oh-my-pi/pi-coding-agent

command -v bat >/dev/null && bat cache --build >/dev/null
[ "$(basename "${SHELL:-}")" = zsh ] || chsh -s "$(command -v zsh)"
sudo systemctl enable bluetooth.service tailscaled.service 2>/dev/null || true
# ly is the only login screen: CachyOS installs another display manager
# (Plasma Login, or SDDM) that would start after ly and take over. ly runs
# one instance per terminal; use tty1, where boot lands, in place of its
# text login.
for dm in plasmalogin sddm gdm lightdm; do
  sudo systemctl disable "$dm.service" 2>/dev/null || true
done
sudo systemctl disable getty@tty1.service ly@tty2.service 2>/dev/null || true
sudo systemctl enable ly@tty1.service
./harden.sh

if ((${#failed[@]})); then
  echo "Not installed (install by hand or drop from packages.txt): ${failed[*]}"
  echo "Details for each are in $log"
fi
[ -d "$backup" ] && echo "Replaced files were moved to $backup"
echo "Done. Log out and pick niri at the login screen."
