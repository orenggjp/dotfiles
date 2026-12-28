#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
THEME_NAME="OrenguRice"

link_item() {
    local src="$1"
    local dest="$2"

    # Back up real files/folders if they exist and aren't already symlinks
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "Backing up $dest -> $BACKUP_DIR/"
        mv "$dest" "$BACKUP_DIR/"
    fi

    mkdir -p "$(dirname "$dest")"
    ln -sfn "$src" "$dest"
    echo "Linked: $dest -> $src"
}

if [[ "${1:-}" == "--packages" ]]; then
    bash "$DOTFILES_DIR/scripts/install-packages.sh"
fi

echo "=== Installing Linux Mint Dotfiles ==="

# 1. Shell configs
link_item "$DOTFILES_DIR/shell/.zshrc" "$HOME/.zshrc"
link_item "$DOTFILES_DIR/shell/.zprofile" "$HOME/.zprofile"
link_item "$DOTFILES_DIR/starship.toml" "$CONFIG_DIR/starship.toml"

# 2. Terminal & Launcher
link_item "$DOTFILES_DIR/terminal/kitty" "$CONFIG_DIR/kitty"
link_item "$DOTFILES_DIR/launcher/rofi" "$CONFIG_DIR/rofi"
link_item "$DOTFILES_DIR/editor/nvim" "$CONFIG_DIR/nvim"
link_item "$DOTFILES_DIR/system/fastfetch" "$CONFIG_DIR/fastfetch"

# 3. Custom Cinnamon CSS Theme
link_item "$DOTFILES_DIR/theme/cinnamon" "$HOME/.themes/$THEME_NAME/cinnamon"

# 4. Custom Scripts (makes them runnable from anywhere in your terminal)
mkdir -p "$HOME/.local/bin"
for script in "$DOTFILES_DIR"/scripts/*.sh; do
    [ -e "$script" ] || continue
    chmod +x "$script"
    link_item "$script" "$HOME/.local/bin/$(basename "${script%.sh}")"
done

# 5. Cinnamon Desktop Preferences
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.cinnamon.desktop.default-applications.terminal exec 'kitty'
    echo "Set Kitty as default Cinnamon terminal"
fi

link_item "$DOTFILES_DIR/system/theme-switcher.desktop" "$HOME/.local/share/applications/theme-switcher.desktop"

echo "=== Done! ==="
