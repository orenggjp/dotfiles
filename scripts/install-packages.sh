#!/usr/bin/env bash
set -euo pipefail

echo "=== Installing OrenguRice Packages for Linux Mint ==="
sudo apt update
sudo apt install -y zsh kitty rofi curl git ripgrep fd-find build-essential unzip xclip

# Starship prompt
if ! command -v starship >/dev/null 2>&1; then
    curl -fsSL https://githubusercontent.com | sh -s -- -y
fi

# Fastfetch
if ! command -v fastfetch >/dev/null 2>&1; then
    sudo add-apt-repository -y ppa:zhangsongcui3371/fastfetch
    sudo apt update
    sudo apt install -y fastfetch
fi

# Latest Neovim (required for LazyVim)
if [ ! -x /usr/local/bin/nvim ]; then
    curl -LO https://github.com
    sudo rm -rf /opt/nvim-linux-x86_64
    sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
    rm -f nvim-linux-x86_64.tar.gz
    sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
fi

# JetBrainsMono Nerd Font
if [ ! -f "$HOME/.local/share/fonts/JetBrainsMonoNerdFont-Regular.ttf" ]; then
    mkdir -p "$HOME/.local/share/fonts"
    curl -fLo "$HOME/.local/share/fonts/JetBrainsMonoNerdFont-Regular.ttf" \
        https://github.com
    fc-cache -fv
fi

echo "=== All packages installed! ==="
