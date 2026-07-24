plugins=(git vi-mode)

# Locale
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Preferred editor
export EDITOR=$([ -n "$SSH_CONNECTION" ] && echo vim || echo nvim)

# Compilation flags
export CPPFLAGS="-I/opt/homebrew/opt/openjdk/include"

# Aliases and functions
[ -f ~/.zsh/aliases.zsh ] && source ~/.zsh/aliases.zsh
[ -f ~/.zsh/functions.zsh ] && source ~/.zsh/functions.zsh

# Syntax highlighting & autosuggestions
[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && \
    source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && \
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

ZSH_THEME="robbyrussell"

export ZSH="$HOME/.oh-my-zsh"

source $ZSH/oh-my-zsh.sh
