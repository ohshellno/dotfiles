#!/usr/bin/env bash
# restore.sh: after the reinstall and install.sh, put back what backup.sh
# saved, under this user's names.
#   restore.sh <box-backup-….tar.gpg>
# The old Linux and GitHub names, recorded in the backup, are rewritten to
# the new ones everywhere in omp's memory, sessions and prompt history, so
# omp knows you only by the new names. The new GitHub name comes from git's
# user.name and user.email (the dotfiles set them). Then it checks: any
# file still holding an old name is listed and the run fails. Safe to
# rerun. Close omp first: its databases must not change underneath.
set -euo pipefail

file=${1:?usage: restore.sh <box-backup-….tar.gpg>}
agent=$HOME/.omp/agent
if pgrep -u "$USER" -af 'bin/omp|pi-coding-agent' | grep -qv -e auth-broker -e auth-gateway; then
  echo "restore.sh: close omp first" >&2
  exit 1
fi
new_gh=$(git config user.name)
new_gh_id=$(git config user.email | sed -n 's/^\([0-9]\+\)+.*/\1/p')
[ -n "$new_gh" ] && [ -n "$new_gh_id" ] ||
  { echo "restore.sh: git user.name and a GitHub noreply user.email must be set" >&2; exit 1; }

stage=$(mktemp -d "${XDG_RUNTIME_DIR:-/tmp}/box-restore.XXXXXX")
trap 'rm -rf "$stage"' EXIT
echo "Passphrase of the backup:"
gpg -d --pinentry-mode loopback "$file" | tar -x -C "$stage"
old_user='' old_home='' old_gh='' old_gh_id=''
while IFS='=' read -r k v; do
  case $k in old_user) old_user=$v ;; old_home) old_home=$v ;; old_gh) old_gh=$v ;; old_gh_id) old_gh_id=$v ;; esac
done <"$stage/manifest"
[ -n "$old_user" ] && [ -n "$old_home" ] && [ -n "$old_gh" ] && [ -n "$old_gh_id" ] ||
  { echo "restore.sh: the backup's manifest is incomplete" >&2; exit 1; }
echo "restore.sh: $old_user -> $USER, $old_home -> $HOME, GitHub $old_gh -> $new_gh"

# The 0day repo goes into the empty folder harden.sh made; a folder that
# already has files (a rerun) is left alone.
if [ -z "$(ls -A /srv/kali/0day)" ]; then
  cp -a "$stage/0day/." /srv/kali/0day/
else
  echo "restore.sh: /srv/kali/0day already has files; leaving it as it is"
fi

# omp's state. A database's old write-ahead log must not meet the restored
# file, so those go first.
mkdir -p "$agent"
find "$stage/omp" -name '*.db' -printf '%P\n' | while IFS= read -r db; do
  rm -f "$agent/$db-wal" "$agent/$db-shm"
done
cp -a "$stage/omp/." "$agent/"
if [ -f "$stage/state/noctalia-settings.toml" ]; then
  mkdir -p "$HOME/.local/state/noctalia"
  cp -a "$stage/state/noctalia-settings.toml" "$HOME/.local/state/noctalia/settings.toml"
fi
targets=("$agent" "$HOME/.local/state/noctalia")

# Text files: the GitHub noreply address first, then the GitHub name, the
# home path and the user name, any case.
sedx=(-e "s|$old_gh_id+$old_gh|$new_gh_id+$new_gh|g" -e "s|$old_gh|$new_gh|gI"
  -e "s|$old_home|$HOME|g" -e "s|${old_user^^}|${USER^^}|g" -e "s|$old_user|$USER|gI")
{ grep -rlIiZ -e "$old_user" -e "$old_gh" "${targets[@]}" 2>/dev/null || true; } | xargs -0r sed -i "${sedx[@]}"

# The same rewrite as SQL, for one column.
repl() {
  local e="\"$1\"" v
  e="replace($e,'$old_gh_id+$old_gh','$new_gh_id+$new_gh')"
  for v in "$old_gh" "${old_gh^}" "${old_gh^^}"; do e="replace($e,'$v','$new_gh')"; done
  e="replace($e,'$old_home','$HOME')"
  e="replace($e,'${old_user^^}','${USER^^}')"
  for v in "$old_user" "${old_user^}"; do e="replace($e,'$v','$USER')"; done
  printf %s "$e"
}

# Databases: every text value in every real table. Full-text indexes follow
# through their triggers or a rebuild, and 'optimize' drops the old words
# from them. VACUUM then rewrites the file, so deleted pages can't keep the
# old text either.
find "$agent" -name '*.db' ! -name agent.db ! -name models.db -print0 | while IFS= read -r -d '' db; do
  mapfile -t fts < <(sqlite3 "$db" "select name from sqlite_master where type='table' and sql like 'CREATE VIRTUAL TABLE%fts5%'")
  mapfile -t ext < <(sqlite3 "$db" "select name from sqlite_master where type='table' and sql like 'CREATE VIRTUAL TABLE%fts5%' and sql like '%content=''_%'")
  mapfile -t tables < <(sqlite3 "$db" "select name from sqlite_master where type='table' and sql not like 'CREATE VIRTUAL TABLE%' and name not like 'sqlite_%'")
  sql="BEGIN;"
  for t in "${tables[@]}"; do
    shadow=no
    for v in "${fts[@]}"; do [[ $t != "${v}_"* ]] || shadow=yes; done
    [ "$shadow" = no ] || continue
    while IFS= read -r c; do
      sql+="UPDATE \"$t\" SET \"$c\" = $(repl "$c") WHERE typeof(\"$c\") = 'text'"
      sql+=" AND (\"$c\" LIKE '%$old_user%' OR \"$c\" LIKE '%$old_gh%');"
    done < <(sqlite3 "$db" "select name from pragma_table_info('$t')")
  done
  for v in "${ext[@]}"; do sql+="INSERT INTO \"$v\"(\"$v\") VALUES('rebuild');"; done
  for v in "${fts[@]}"; do sql+="INSERT INTO \"$v\"(\"$v\") VALUES('optimize');"; done
  sql+="COMMIT; VACUUM;"
  sqlite3 "$db" "$sql"
done

# Names of files and folders.
find "${targets[@]}" -depth -iname "*$old_user*" -print0 | while IFS= read -r -d '' p; do
  mv "$p" "$(dirname "$p")/$(basename "$p" | sed "${sedx[@]}")"
done

# The proof: no byte of the old names left in anything restored. agent.db
# (the new logins) and models.db (a cache) were never part of the backup.
left=$(grep -rlai --exclude='agent.db*' --exclude='models.db*' -e "$old_user" -e "$old_gh" \
  "${targets[@]}" /srv/kali/0day 2>/dev/null || true)
named=$(find "${targets[@]}" /srv/kali/0day -iname "*$old_user*" 2>/dev/null || true)
if [ -n "$left$named" ]; then
  echo "restore.sh: old names still found in:" >&2
  printf '%s\n' "$left" "$named" | grep . >&2
  exit 1
fi
echo "restore.sh: done; nothing restored holds the old names. Start omp and log in."
