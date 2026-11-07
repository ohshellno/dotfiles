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
# puts on PATH), the codecrafters CLI (it sudos into /usr/local/bin) and
# trafilatura as a uv tool.
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
command -v herdr >/dev/null || curl -fsSL https://herdr.dev/install.sh | sh
command -v omp >/dev/null || bun install -g @oh-my-pi/pi-coding-agent
command -v codecrafters >/dev/null || curl -fsSL https://codecrafters.io/install.sh | sh
command -v trafilatura >/dev/null || uv tool install trafilatura

command -v bat >/dev/null && bat cache --build >/dev/null
# Through sudo, which is already open: plain chsh would ask for the password.
zsh=$(command -v zsh)
[ "$(getent passwd "$USER" | cut -d: -f7)" = "$zsh" ] || sudo chsh -s "$zsh" "$USER"
sudo systemctl enable bluetooth.service 2>/dev/null || true
# ly is the only login screen: CachyOS installs another display manager
# (Plasma Login, or SDDM) that would start after ly and take over. ly runs
# one instance per terminal; use tty1, where boot lands, in place of its
# text login.
for dm in plasmalogin sddm gdm lightdm; do
  sudo systemctl disable "$dm.service" 2>/dev/null || true
done
sudo systemctl disable getty@tty1.service ly@tty2.service 2>/dev/null || true
sudo systemctl enable ly@tty1.service

# Box joins NetBird before harden.sh, whose wall test checks box's NetBird
# address. NetBird writes its own service unit: the package only ships a
# template whose socket the netbird command does not look for. The first
# `netbird up` prints a login link; open it and log in.
[ -f /etc/systemd/system/netbird.service ] || sudo netbird service install
sudo systemctl enable --now netbird.service
ip -4 -o addr show wt0 2>/dev/null | grep -q inet || sudo netbird up
./harden.sh

# ~/Projects/0day is the kali container's work folder, kept on /srv by
# harden.sh.
mkdir -p "$HOME/Projects"
ln -sfn /srv/kali/0day "$HOME/Projects/0day"

# My user services: the AI gateway the bots use, Matrix for their reports,
# then each bot's container and key, the chat bridges and the scheduled bot jobs.
# The kali container last. Each step skips what is already there.
systemctl --user daemon-reload
systemctl --user enable --now omp-auth-broker.service omp-auth-gateway.service
matrix-setup
for dir in "$HOME"/.config/bots/*/; do
  b=$(basename "$dir")
  [ "$b" != template ] || continue
  sudo -n -u bots /usr/local/bin/bot-run "$b" built || bot build "$b"
  sudo -n -u bots /usr/local/bin/bot-run "$b" has-key || bot key "$b"
done
systemctl --user enable --now bot-bridge@{guru,mesh,root}.service \
  bot-flow-{mesh,mesh-web,root}.timer
podman --root /srv/kali/storage image exists localhost/kali-pwn || kali --build

if ((${#failed[@]})); then
  echo "Not installed (install by hand or drop from packages.txt): ${failed[*]}"
  echo "Details for each are in $log"
fi
[ -d "$backup" ] && echo "Replaced files were moved to $backup"
echo "Done. Log out and pick niri at the login screen."
