# Generated Sombra shell colors; shell behavior remains in .zshrc.
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#999999"
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS
  --color=bg:#000000,bg+:#1a1a1a,fg:#ffffff,fg+:#ffffff
  --color=hl:#ffffff,hl+:#ffffff,info:#a6adc8,prompt:#ffffff
  --color=pointer:#ffffff,marker:#a6e3a1,spinner:#ffffff,header:#ffffff
  --color=border:#555555
"
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND="bg=#1a1a1a,fg=#ffffff,bold"
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND="bg=#f38ba8,fg=#000000,bold"
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES=(
  default 'fg=#ffffff' unknown-token 'fg=#f38ba8'
  reserved-word 'fg=#cba6f7' alias 'fg=#89b4fa'
  builtin 'fg=#89b4fa' function 'fg=#89b4fa' command 'fg=#89b4fa'
  precommand 'fg=#cba6f7' commandseparator 'fg=#9399b2'
  hashed-command 'fg=#89b4fa' autodirectory 'fg=#89b4fa'
  path 'fg=#89b4fa' globbing 'fg=#f5c2e7'
  single-quoted-argument 'fg=#a6e3a1' double-quoted-argument 'fg=#a6e3a1'
  dollar-quoted-argument 'fg=#a6e3a1' back-quoted-argument 'fg=#a6e3a1'
  dollar-double-quoted-argument 'fg=#f5c2e7' back-double-quoted-argument 'fg=#f5c2e7'
  assign 'fg=#ffffff' redirection 'fg=#89dceb' comment 'fg=#9399b2,italic'
)
