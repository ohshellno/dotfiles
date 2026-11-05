# PATH
export PATH="$HOME/.local/bin:$HOME/.bun/bin:/usr/local/bin:$PATH"
export PATH="$HOME/.pixi/bin:$PATH"
export GOPATH="$HOME/.local/share/go"
export PATH="$GOPATH/bin:$HOME/.cargo/bin:$HOME/.opencode/bin:$PATH"
typeset -U path PATH

# Defaults
export EDITOR="nvim"
export VISUAL="nvim"
export GIT_EDITOR="nvim"
export SUDO_EDITOR="nvim"
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
export MANPAGER="nvim +Man!"
export MANWIDTH=999

[ -f "$HOME/.config/zsh/host-flags.zsh" ] && source "$HOME/.config/zsh/host-flags.zsh"

# Catppuccin Mocha
if command -v vivid >/dev/null 2>&1; then
  _vivid_lscolors="$(vivid generate catppuccin-mocha 2>/dev/null)"
  if [[ -n "$_vivid_lscolors" ]]; then
    export LS_COLORS="$_vivid_lscolors"
  fi
  unset _vivid_lscolors
fi

export FZF_DEFAULT_OPTS="
  --height 40%
  --layout=reverse
  --border=rounded
  --prompt='  '
  --pointer=''
  --marker='✓'
"

# Shared Sombra text, completion, and search colors.
source "$HOME/.config/zsh/sombra.zsh"

# Starship
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "$ZINIT_HOME/zinit.zsh"

# Transient prompt -- do not change this
TRANSIENT_PROMPT_TRANSIENT_PROMPT="%F{74c7ec}%f"
zinit light olets/zsh-transient-prompt

# Zsh core
autoload -Uz compinit edit-command-line magic-space zmv select-word-style
zmodload zsh/complist 2>/dev/null || true

select-word-style bash
WORDCHARS="${WORDCHARS//\/}"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
HISTDUP=erase

setopt appendhistory
setopt sharehistory
setopt inc_append_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
setopt hist_reduce_blanks

# Shell behavior
setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushd_silent
setopt extended_glob
setopt no_case_glob
setopt complete_in_word
setopt always_to_end

# Completion style
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes
zstyle ':completion:*' list-dirs-first true
zstyle ':completion:*' squeeze-slashes true

zstyle ':fzf-tab:*' fzf-command fzf
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -la --color=always --icons --group-directories-first $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -la --color=always --icons --group-directories-first $realpath'

# Completion init
zinit light zsh-users/zsh-completions

# Filter out missing completion dirs (e.g. homebrew on nix-managed macs)
fpath=(${fpath:#/opt/homebrew/share/zsh/site-functions})

if [[ "${ZSH_HOST_HEADLESS:-0}" == "1" ]]; then
  compinit -C
else
  # Run the completion security audit at most once per day. The cached path
  # still regenerates automatically when no dump exists.
  typeset _zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"
  if [[ -n $_zcompdump(#qN.mh+24) ]]; then
    compinit -d "$_zcompdump"
    command touch "$_zcompdump"
  else
    compinit -C -d "$_zcompdump"
  fi
  unset _zcompdump
fi

zinit cdreplay -q

# OMZ snippets without full Oh My Zsh. They are not needed to draw the first
# prompt, so load them immediately afterward.
zinit ice wait lucid
zinit snippet OMZL::git.zsh
zinit ice wait lucid
zinit snippet OMZP::git
zinit ice wait lucid
zinit snippet OMZP::sudo
zinit ice wait lucid
zinit snippet OMZP::command-not-found

# Better completions
if command -v carapace >/dev/null 2>&1; then
  export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
  source <(carapace _carapace)
fi

# Plugins after compinit
zinit ice wait lucid
zinit light Aloxaf/fzf-tab

# The completion strategy invokes the full completion system while typing.
# History-only suggestions avoid that synchronous per-keystroke work.
ZSH_AUTOSUGGEST_STRATEGY=(history)
zinit light zsh-users/zsh-autosuggestions

HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1
zinit light zsh-users/zsh-history-substring-search

# Syntax highlighting must be the final plugin and can initialize after the
# first prompt without delaying it.
unset ZSH_HIGHLIGHT_PATTERNS
zinit ice wait lucid
zinit light zsh-users/zsh-syntax-highlighting

# Keys
bindkey -e
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey -M emacs '^P' history-substring-search-up
bindkey -M emacs '^N' history-substring-search-down

[[ -n "${terminfo[kcuu1]}" ]] && bindkey "${terminfo[kcuu1]}" history-substring-search-up
[[ -n "${terminfo[kcud1]}" ]] && bindkey "${terminfo[kcud1]}" history-substring-search-down

bindkey '^x^e' edit-command-line
bindkey ' ' magic-space
bindkey '^[w' kill-region
bindkey '^_' undo
bindkey '^[r' redo
bindkey '^[[C' autosuggest-accept
bindkey '^[f' autosuggest-forward-word

# Aliases
alias c='clear'

alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias edit='nvim'
alias open='nvim'

alias ls='eza -l --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first'
alias la='eza -la --icons --group-directories-first'
alias tree='eza --tree -L 2 --icons'

alias cat='bat'
alias grep='rg'
alias rg='rg'
alias f='fzf'
alias zz='zoxide query -i'

alias lg='lazygit'
alias top='btop'
alias df='duf'
alias ducks='dust'
alias md='glow'
alias dns='dog'
alias bench='hyperfine'

# Repo jumps
.rs() { cd ~/Code; }
# Global pipe aliases
alias -g G='| grep'
alias -g R='| rg'
alias -g H='| head'
alias -g T='| tail'
alias -g L='| less'
alias -g C='| wc -l'
alias -g N='> /dev/null 2>&1'

dallow() { direnv allow; }
dreload() { direnv reload; }
dstatus() { direnv status; }

# AI sessions: open or reattach a herdr session. omp panes start as zsh;
# claude panes run claude. An SSH login opens `ai` by itself (bottom of file).
ai()       { HERDR_CONFIG_PATH="$HOME/.config/herdr/omp.toml" herdr --session omp; }
aiclaude() { HERDR_CONFIG_PATH="$HOME/.config/herdr/claude.toml" herdr --session claude; }
# Close every herdr session and drop omp's saved tabs, so the next `ai` or
# SSH login starts fresh. Detached, so it survives the tab it kills.
aifresh() {
  setsid -f sh -c 'herdr session stop default; herdr session stop omp; herdr session delete omp' \
    >/dev/null 2>&1 </dev/null
}

# CachyOS system. omp updates outside paru, and each update resets its banner.
up() { paru -Syu "$@" && omp update && omp-box-banner; }
snap() { sudo snapper -c root create -d "${*:-manual}"; }
snaps() { sudo snapper -c root list; }

# Fuzzy helpers
cdf() {
  local dir
  dir=$(fd --type d --hidden --exclude .git | fzf) && cd "$dir"
}

nvf() {
  local file
  file=$(fd --type f --hidden --exclude .git | fzf --preview 'bat --style=numbers --color=always {}') && nvim "$file"
}

rgf() {
  rg --line-number --hidden --glob "!.git" "$@" | fzf --ansi
}

gitf() {
  local file
  file=$(git ls-files 2>/dev/null | fzf --preview 'bat --style=numbers --color=always {}') && nvim "$file"
}

gcbf() {
  local branch
  branch=$(git branch --all --color=always | sed 's/^[* ] //' | fzf --ansi | sed 's#remotes/origin/##') && git checkout "$branch"
}

mdf() {
  local file
  file=$(fd --extension md --hidden --exclude .git | fzf --preview 'glow {}') && glow "$file"
}

readme() {
  if [[ -f README.md ]]; then
    glow README.md
  else
    glow
  fi
}

# System helpers
pathlines() {
  echo "$PATH" | tr ':' '\n'
}

biggest() {
  du -ah "${1:-.}" 2>/dev/null | sort -h | tail -n 30
}

ips() {
  if [[ "$(uname -s)" == "Darwin" ]]; then
    ifconfig | awk '
      /^[A-Za-z0-9]/ {
        iface=$1
        sub(":", "", iface)
      }
      /inet / && $2 != "127.0.0.1" {
        printf "%s\tipv4\t%s\n", iface, $2
      }
      /inet6 / && $2 != "::1" {
        printf "%s\tipv6\t%s\n", iface, $2
      }
    '
    return 0
  fi

  if ! command -v jq >/dev/null 2>&1; then
    echo "missing dependency: jq"
    return 1
  fi

  ip -j addr | jq '.[] | {
    interface: .ifname,
    state: .operstate,
    addresses: [.addr_info[]? | { family, local, prefixlen }]
  }'
}

ports() {
  if [[ "$(uname -s)" == "Darwin" ]]; then
    lsof -nP -iTCP -sTCP:LISTEN -iUDP | awk '
      NR == 1 {
        printf "%-6s %-24s %s\n", "PROTO", "LOCAL", "PROCESS"
        next
      }
      {
        printf "%-6s %-24s %s[%s]\n", $8, $9, $1, $2
      }
    '
    return 0
  fi

  ss -H -tulpn | awk '
    {
      proto=$1
      local=$5
      proc=$0
      sub(/^.*users:\(\(*/, "", proc)
      sub(/\)\).*/, "", proc)
      if (proc == $0) proc="-"
      printf "%-6s %-24s %s\n", proto, local, proc
    }
  '
}

compare() {
  if [[ "$#" -lt 2 ]]; then
    echo "usage: compare '<cmd1>' '<cmd2>'"
    return 1
  fi

  hyperfine "$@"
}

help() {
  "$@" --help 2>&1 | bat --plain --language=help
}

# Nushell
nush() {
  if ! command -v nu >/dev/null 2>&1; then
    echo "nushell is not installed"
    return 1
  fi

  echo "Entering Nushell. Type 'exit' to return to Zsh."
  nu
}

# Config helpers
reload() {
  source ~/.zshrc
}

zshrc() {
  nvim "$HOME/.dotfiles/home/.zshrc"
}

# Integrations
if command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)"
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh --cmd cd)"
fi

if command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh --disable-up-arrow --disable-ai)"
fi

[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# Start omp in its own empty base, away from configs and keys.
omp() {
  mkdir -p "$HOME/.base"
  command omp --cwd "$HOME/.base" "$@"
}

# SSH from the phone lands straight in the omp herdr session. Only for an
# interactive shell on a terminal (scp and `ssh box cmd` are untouched) and
# never inside herdr itself, whose panes inherit SSH_CONNECTION. `ai` runs as
# a normal command, so leaving herdr, or herdr failing, drops to this shell
# instead of ending the login. To skip it: ssh box -t env NOAI=1 zsh
if [[ -o interactive && -n $SSH_CONNECTION && -t 0 && -z $NOAI &&
  -z $HERDR_PANE_ID$HERDR_TAB_ID$HERDR_WORKSPACE_ID ]]; then
  ai
fi
