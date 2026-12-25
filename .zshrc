# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

source ~/.exports

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
ZSH_THEME="kardan"

# Auto-update oh-my-zsh in the background without prompting, weekly.
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 7

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

ZSH_CUSTOM=$HOME/.oh-my-zsh-custom

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# Note on order: zsh-autosuggestions before zsh-syntax-highlighting, and
# history-substring-search last (it must load after syntax-highlighting).
plugins=(git brew macos python pip screen vi-mode vundle web-search nmap aws redis-cli zsh-autosuggestions zsh-syntax-highlighting history-substring-search)

# Keep only the first copy of each PATH entry (nested shells re-run this file).
typeset -U path PATH

export HOMEBREW_PREFIX="/opt/homebrew";
export HOMEBREW_CELLAR="/opt/homebrew/Cellar";
export HOMEBREW_REPOSITORY="/opt/homebrew";
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin${PATH+:$PATH}";
export MANPATH="/opt/homebrew/share/man${MANPATH+:$MANPATH}:";
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}";
export PATH=$(brew --prefix)/opt/python/libexec/bin:$HOME/bin:/usr/local/bin:/usr/local/sbin:$PATH:$HOME/.local/bin

source $ZSH/oh-my-zsh.sh

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
alias gtwhois="whois -h who.is.gatech.edu $1"
alias ls="ls -lahG"
alias diff="diff -u"

# Fix history substring search
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Fabric (https://github.com/danielmiessler/fabric) pattern aliases, if present
if [ -f "$HOME/.config/fabric/fabric-bootstrap.inc" ]; then . "$HOME/.config/fabric/fabric-bootstrap.inc"; fi
