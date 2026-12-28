#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$HOME/dotfiles"
KITTY_CONF="$DOTFILES_DIR/terminal/kitty/kitty.conf"
ROFI_CONF="$DOTFILES_DIR/launcher/rofi/config.rasi"
CINNAMON_CSS="$DOTFILES_DIR/theme/cinnamon/cinnamon.css"
WALLPAPER_DIR="$DOTFILES_DIR/wallpapers"

MODE="${1:-}"

case "$MODE" in
    cyan)    ACCENT="#38bdf8"; RGB="56, 189, 248" ;;
    amber)   ACCENT="#f59e0b"; RGB="245, 158, 11" ;;
    emerald) ACCENT="#10b981"; RGB="16, 185, 129" ;;
    rose)    ACCENT="#f43f5e"; RGB="244, 63, 94" ;;
    cosmos)  ACCENT="#60a5fa"; RGB="96, 165, 250" ;;
    *) echo "Usage: theme-switch [cyan|amber|emerald|rose|cosmos]"; exit 1 ;;
esac

for f in "$KITTY_CONF" "$ROFI_CONF" "$CINNAMON_CSS"; do
    sed -i -E "s/#(38bdf8|f59e0b|10b981|f43f5e|60a5fa)/$ACCENT/g" "$f"
done

sed -i -E "s/rgba\((56, 189, 248|245, 158, 11|16, 185, 129|244, 63, 94|96, 165, 250),/rgba($RGB,/g" "$CINNAMON_CSS"

for ext in jpg jpeg png webp; do
    if [ -f "$WALLPAPER_DIR/$MODE.$ext" ]; then
        gsettings set org.cinnamon.desktop.background picture-uri "file://$WALLPAPER_DIR/$MODE.$ext"
        break
    fi
done

kill -SIGUSR1 $(pidof kitty) 2>/dev/null || true
gsettings set org.cinnamon.theme name "Mint-Y-Dark"
gsettings set org.cinnamon.theme name "OrenguRice"

echo "Switched OrenguRice theme accent to: $MODE ($ACCENT)"
