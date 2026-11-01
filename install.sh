#!/usr/bin/env bash
# Set up a CachyOS laptop from these dotfiles: packages, then links into ~.
# Safe to rerun. Files already in ~ that would be replaced move to
# ~/.dotfiles-backup first, so nothing is lost.
set -euo pipefail
cd "$(dirname "$0")"

command -v paru >/dev/null || sudo pacman -S --needed --noconfirm paru

failed=()
while read -r pkg; do
  paru -S --needed --noconfirm "$pkg" >/dev/null 2>&1 || failed+=("$pkg")
done < <(grep -v '^\s*#' packages.txt | tr -s ' \t' '\n' | grep .)

backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
while IFS= read -r -d '' file; do
  rel=${file#home/}
  target="$HOME/$rel"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mkdir -p "$backup/$(dirname "$rel")"
    mv "$target" "$backup/$rel"
  fi
done < <(find home -type f -print0)
stow --restow --target="$HOME" home

command -v bat >/dev/null && bat cache --build >/dev/null
[ "$(basename "${SHELL:-}")" = zsh ] || chsh -s "$(command -v zsh)"
sudo systemctl enable ly.service bluetooth.service tailscaled.service 2>/dev/null || true

if ((${#failed[@]})); then
  echo "Not installed (install by hand or drop from packages.txt): ${failed[*]}"
fi
[ -d "$backup" ] && echo "Replaced files were moved to $backup"
echo "Done. Log out and pick niri at the login screen."
