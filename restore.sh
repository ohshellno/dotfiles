#!/usr/bin/env bash
# restore.sh: after the reinstall and install.sh, put back what backup.sh
# saved, under this machine's new names.
#   restore.sh <backup-….tar.gpg>
# The old Linux user, home, hostname and GitHub account, recorded in the
# backup, are rewritten to the new ones everywhere in omp's memory, sessions
# and prompt history, so omp knows only the new names. The new GitHub name
# comes from git's user.name and user.email (the dotfiles set them). Then it
# checks: any file still holding an old name is listed and the run fails.
# Safe to rerun. Close omp first: its databases must not change underneath.
set -euo pipefail

file=${1:?usage: restore.sh <backup-….tar.gpg>}
agent=$HOME/.omp/agent
if pgrep -u "$USER" -af 'bin/omp|pi-coding-agent' | grep -qv -e auth-broker -e auth-gateway; then
  echo "restore.sh: close omp first" >&2
  exit 1
fi
NEW_GH=$(git config user.name)
NEW_GH_ID=$(git config user.email | sed -n 's/^\([0-9]\+\)+.*/\1/p')
NEW_HOST=$(uname -n)
[ -n "$NEW_GH" ] && [ -n "$NEW_GH_ID" ] ||
  { echo "restore.sh: git user.name and a GitHub noreply user.email must be set" >&2; exit 1; }

stage=$(mktemp -d "${XDG_RUNTIME_DIR:-/tmp}/restore.XXXXXX")
trap 'rm -rf "$stage"' EXIT
echo "Passphrase of the backup:"
gpg -d --pinentry-mode loopback "$file" | tar -x -C "$stage"
OLD_USER='' OLD_HOME='' OLD_HOST='' OLD_GH='' OLD_GH_ID=''
while IFS='=' read -r k v; do
  case $k in
    old_user) OLD_USER=$v ;; old_home) OLD_HOME=$v ;; old_host) OLD_HOST=$v ;;
    old_gh) OLD_GH=$v ;; old_gh_id) OLD_GH_ID=$v ;;
  esac
done <"$stage/manifest"
[ -n "$OLD_USER" ] && [ -n "$OLD_HOME" ] && [ -n "$OLD_HOST" ] && [ -n "$OLD_GH" ] && [ -n "$OLD_GH_ID" ] ||
  { echo "restore.sh: the backup's manifest is incomplete" >&2; exit 1; }
echo "restore.sh: user $OLD_USER -> $USER, home $OLD_HOME -> $HOME, host $OLD_HOST -> $NEW_HOST, GitHub $OLD_GH -> $NEW_GH"
export OLD_USER OLD_HOME OLD_HOST OLD_GH OLD_GH_ID NEW_GH NEW_GH_ID NEW_HOST

# The 0day repo goes into the folder harden.sh made, which holds only
# snapper's .snapshots when fresh; one that already has files (a rerun) is
# left alone.
if [ -z "$(ls -A /srv/kali/0day | grep -vx .snapshots)" ]; then
  rsync -a --exclude=/.snapshots "$stage/0day/" /srv/kali/0day/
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

# The rename, then the proof, over everything restored. agent.db (the new
# logins) and models.db (a cache) were never part of the backup.
python3 - "$agent" "$HOME/.local/state/noctalia" /srv/kali/0day <<'PY'
import os, re, sqlite3, sys

E = os.environ
targets = sys.argv[1:]
skip = ("agent.db", "models.db")

def keep_case(new, found):
    if found.isupper():
        return new.upper()
    if found[:1].isupper():
        return new[:1].upper() + new[1:]
    return new

# The GitHub noreply address first, then the GitHub name, the home path and
# the user name, anywhere and in any case. The hostname only as a whole word,
# since it may be an everyday word: "\n" and other escapes in JSON text count
# as a word edge, letters and digits do not.
rules = [
    (re.compile(re.escape(E["OLD_GH_ID"] + "+" + E["OLD_GH"]), re.I), lambda m: E["NEW_GH_ID"] + "+" + E["NEW_GH"]),
    (re.compile(re.escape(E["OLD_GH"]), re.I), lambda m: E["NEW_GH"]),
    (re.compile(re.escape(E["OLD_HOME"])), lambda m: E["HOME"]),
    (re.compile(re.escape(E["OLD_USER"]), re.I), lambda m: keep_case(E["USER"], m.group()) if m.group().isupper() else E["USER"]),
]
if E["OLD_HOST"] != E["NEW_HOST"]:
    word = r"(?:(?<=\\[nrt])|(?<![A-Za-z0-9]))" + re.escape(E["OLD_HOST"]) + r"(?![A-Za-z0-9])"
    rules.append((re.compile(word, re.I), lambda m: keep_case(E["NEW_HOST"], m.group())))

def has_old(s):
    return isinstance(s, str) and any(r.search(s) for r, _ in rules)

def fix(s):
    if not isinstance(s, str):
        return s
    for r, f in rules:
        s = r.sub(f, s)
    return s

def files(top):
    for root, _, names in os.walk(top):
        for n in names:
            yield os.path.join(root, n)

def text(path):
    with open(path, "rb") as f:
        return f.read().decode("utf-8", "surrogateescape")

def is_db(path):
    with open(path, "rb") as f:
        return f.read(16) == b"SQLite format 3\x00"

def rewrite_db(path):
    con = sqlite3.connect(path, isolation_level=None)
    con.create_function("has_old", 1, lambda v: 1 if has_old(v) else 0, deterministic=True)
    con.create_function("fix", 1, fix, deterministic=True)
    q = "select name, sql from sqlite_master where type='table'"
    fts = [n for n, s in con.execute(q) if s and s.upper().startswith("CREATE VIRTUAL TABLE") and "fts5" in s.lower()]
    ext = [n for n, s in con.execute(q) if n in fts and re.search(r"content\s*=\s*'[^']+'", s)]
    real = [n for n, s in con.execute(q)
            if s and not s.upper().startswith("CREATE VIRTUAL TABLE") and not n.startswith("sqlite_")
            and not any(n.startswith(v + "_") for v in fts)]
    con.execute("BEGIN")
    for t in real:
        for (c,) in con.execute(f"select name from pragma_table_info('{t}')").fetchall():
            con.execute(f'UPDATE "{t}" SET "{c}" = fix("{c}") WHERE typeof("{c}") = \'text\' AND has_old("{c}")')
    # External-content indexes follow a rebuild; 'optimize' then drops old
    # words from every index, and VACUUM rewrites the file so freed pages
    # can't keep old text either.
    for v in ext:
        con.execute(f'INSERT INTO "{v}"("{v}") VALUES(\'rebuild\')')
    for v in fts:
        con.execute(f'INSERT INTO "{v}"("{v}") VALUES(\'optimize\')')
    con.execute("COMMIT")
    con.execute("VACUUM")
    con.close()

renames = 0
for top in targets[:2]:  # 0day is restored as is
    if not os.path.isdir(top):
        continue
    for p in list(files(top)):
        if os.path.basename(p).split("-")[0] in skip:
            continue
        if is_db(p):
            rewrite_db(p)
        else:
            s = text(p)
            if "\x00" not in s[:8192] and has_old(s):
                with open(p, "wb") as f:
                    f.write(fix(s).encode("utf-8", "surrogateescape"))
    for root, dirs, names in os.walk(top, topdown=False):
        for n in dirs + names:
            if has_old(n):
                os.rename(os.path.join(root, n), os.path.join(root, fix(n)))
                renames += 1

# The proof: every restored file, read as raw bytes, holds no old name.
left = []
for top in targets:
    if not os.path.isdir(top):
        continue
    for p in files(top):
        if os.path.basename(p).split("-")[0] in skip:
            continue
        if has_old(text(p)) or has_old(os.path.relpath(p, top)):
            left.append(p)
if left:
    print("restore.sh: old names still found in:", *left, sep="\n  ", file=sys.stderr)
    sys.exit(1)
print(f"restore.sh: renamed {renames} paths; nothing restored holds the old names")
PY
echo "restore.sh: done. Start omp and log in."
