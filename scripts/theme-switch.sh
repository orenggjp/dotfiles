#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$HOME/dotfiles"
KITTY_CONF="$DOTFILES_DIR/terminal/kitty/kitty.conf"
ROFI_CONF="$DOTFILES_DIR/launcher/rofi/config.rasi"
CINNAMON_CSS="$DOTFILES_DIR/theme/cinnamon/cinnamon.css"
WALLPAPER_DIR="$DOTFILES_DIR/wallpapers"

MODE="${1:-}"

case "$MODE" in
    cyan)
        ACCENT="#38bdf8"
        ACCENT_RGB="56, 189, 248"
        ;;
    amber)
        ACCENT="#f59e0b"
        ACCENT_RGB="245, 158, 11"
        ;;
    emerald)
        ACCENT="#10b981"
        ACCENT_RGB="16, 185, 129"
        ;;
    *)
        echo "Usage: theme-switch [cyan|amber|emerald]"
        exit 1
        ;;
esac

# 1. Swap accent colors across Kitty, Rofi, and Cinnamon CSS
for file in "$KITTY_CONF" "$ROFI_CONF" "$CINNAMON_CSS"; do
    sed -i -E "s/#(38bdf8|f59e0b|10b981)/$ACCENT/g" "$file"
done

sed -i -E "s/rgba\((56, 189, 248|245, 158, 11|16, 185, 129),/rgba($ACCENT_RGB,/g" "$CINNAMON_CSS"

# 2. Switch desktop wallpaper if a matching image exists (jpg or png)
for ext in jpg jpeg png webp; do
    if [ -f "$WALLPAPER_DIR/$MODE.$ext" ]; then
        gsettings set org.cinnamon.desktop.background picture-uri "file://$WALLPAPER_DIR/$MODE.$ext"
        echo "Wallpaper set to: $MODE.$ext"
        break
    fi
done

# 3. Reload Kitty & Cinnamon CSS live
kill -SIGUSR1 $(pidof kitty) 2>/dev/null || true
gsettings set org.cinnamon.theme name "Mint-Y-Dark"
gsettings set org.cinnamon.theme name "OrenguRice"

echo "Switched OrenguRice theme accent to: $MODE ($ACCENT)"
