export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"

[ -f $XDG_CONFIG_HOME/env ] && source $XDG_CONFIG_HOME/env

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias man='LANG=ja_JP.UTF-8 man'
alias vi='nvim'

autoload -Uz colors
colors

autoload -Uz compinit
compinit

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

setopt AUTO_MENU
unsetopt BEEP

eval "$(starship init zsh)"
