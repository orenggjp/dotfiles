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

# Default editor
export EDITOR="nvim"
alias v="nvim"

# Create a directory and immediately cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Universal archive extractor
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2) tar xjf "$1" ;;
            *.tar.gz)  tar xzf "$1" ;;
            *.tar.xz)  tar xJf "$1" ;;
            *.zip)     unzip "$1" ;;
            *.gz)      gunzip "$1" ;;
            *)         echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# One-command dotfiles commit & push
dotpush() {
    local msg="${1:-chore: update dotfiles}"
    (cd ~/dotfiles && git add . && git commit -m "$msg" && git push)
}
if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then fastfetch; fi

# Fish-like ghost-text suggestions & live command syntax highlighting
[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
