#!/usr/bin/env bash
# backup.sh: before wiping box, save what the dotfiles can't rebuild into
# one encrypted file on a USB stick. restore.sh puts it back.
#   backup.sh <folder on the USB stick>
# Saved: the 0day repo (/srv/kali/0day) and omp's memory, sessions and
# prompt history, plus Noctalia's bar layout. Not saved: logins (agent.db),
# device IDs and caches; you log in again after the reinstall.
# Close omp first: its databases must not change while they are copied.
set -euo pipefail

dest=${1:?usage: backup.sh <folder on the USB stick>}
[ -d "$dest" ] && [ -w "$dest" ] || { echo "backup.sh: $dest is not a writable folder" >&2; exit 1; }
# Only an open omp counts: the bots' auth broker and gateway and omp's
# leftover background workers (__omp_worker_*) never write these files.
if pgrep -u "$USER" -af 'bin/omp' | grep -qv -e auth-broker -e auth-gateway; then
  echo "backup.sh: close omp first" >&2
  exit 1
fi

# The names this setup had, for restore.sh to rewrite to the new ones: the
# Linux user and home, the hostname, and the GitHub account gh is logged in
# as. They go only into the encrypted backup, never into the repo.
old_gh=$(gh api user --jq .login)
if [ "$old_gh" = "$(git config user.name)" ]; then
  echo "backup.sh: gh is logged in as the new account ($old_gh); run 'gh auth switch' to the old one first" >&2
  exit 1
fi
old_gh_id=$(gh api user --jq .id)

agent=$HOME/.omp/agent
out=$dest/backup-$(date +%Y%m%d-%H%M).tar.gpg
stage=$(mktemp -d "${XDG_RUNTIME_DIR:-/tmp}/backup.XXXXXX")
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/omp" "$stage/state"
printf 'old_user=%s\nold_home=%s\nold_host=%s\nold_gh=%s\nold_gh_id=%s\n' \
  "$USER" "$HOME" "$(uname -n)" "$old_gh" "$old_gh_id" >"$stage/manifest"
echo "backup.sh: recording old names: user $USER, home $HOME, host $(uname -n), GitHub $old_gh ($old_gh_id)"
# The repo only: snapper's .snapshots inside it are copies, not work.
rsync -a --exclude=/.snapshots /srv/kali/0day/ "$stage/0day/"
for d in sessions memories blobs predict terminal-sessions; do
  [ ! -e "$agent/$d" ] || cp -a "$agent/$d" "$stage/omp/"
done
cp -a "$agent/history.db" "$stage/omp/"
# Every database as one consistent file, its write-ahead log folded in.
find "$stage/omp" \( -name '*.db-wal' -o -name '*.db-shm' \) -delete
find "$agent" \( -path "$agent/memories/*" -o -path "$agent/history.db" \) -name '*.db' -print0 |
  while IFS= read -r -d '' db; do
    sqlite3 "$db" ".backup '$stage/omp/${db#"$agent"/}'"
  done
[ ! -f "$HOME/.local/state/noctalia/settings.toml" ] ||
  cp -a "$HOME/.local/state/noctalia/settings.toml" "$stage/state/noctalia-settings.toml"

echo "Choose a passphrase for the backup (you need it to restore):"
tar -C "$stage" -c . | gpg --symmetric --cipher-algo AES256 --pinentry-mode loopback -o "$out"
sync
echo "Checking the backup opens (enter the passphrase again):"
gpg -d --pinentry-mode loopback "$out" | tar -t | grep -c . | xargs printf 'backup.sh: %s entries readable\n'
echo "Saved $out ($(du -h "$out" | cut -f1))"
