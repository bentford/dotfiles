export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
source "/opt/homebrew/opt/spaceship/spaceship.zsh"


# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

zstyle ':omz:update' frequency 14

export PATH="/opt/homebrew/bin:$HOME/bin:$PATH:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin"

plugins=(git alias-finder tmux)
ZSH_TMUX_AUTOCONNECT=true

export EDITOR="nvim"

source $ZSH/oh-my-zsh.sh


zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' longer yes
zstyle ':omz:plugins:alias-finder' exact yes
zstyle ':omz:plugins:alias-finder' cheaper yes


[[ -f ~/.zsh_local ]] && source ~/.zsh_local
[[ -f ~/.zsh_aliases ]] && source ~/.zsh_aliases
