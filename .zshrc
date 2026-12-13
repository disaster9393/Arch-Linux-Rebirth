# Arch Linux Rebirth - Zsh defaults
autoload -Uz compinit
compinit

setopt autocd
setopt interactivecomments

PROMPT='%F{cyan}rebirth%f %F{blue}%~%f %# '

if command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
