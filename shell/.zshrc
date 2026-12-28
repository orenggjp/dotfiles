# Add custom scripts folder (~/.local/bin) to PATH
export PATH="$HOME/.local/bin:$PATH"

# History settings (saves 10,000 commands across sessions)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS

# Modern tab-completion menu
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Useful aliases
alias ls='ls --color=auto'
alias ll='ls -lah'
alias update='sudo apt update && sudo apt upgrade -y'
alias dots='code ~/dotfiles'
alias reload='source ~/.zshrc && echo "Zsh reloaded!"'

# Initialize Starship prompt
eval "$(starship init zsh)"
alias reload-css='gsettings set org.cinnamon.theme name "Mint-Y-Dark" && gsettings set org.cinnamon.theme name "OrenguRice" && echo "Cinnamon CSS reloaded!"'
