#!/usr/bin/env bash
set -euo pipefail
DOTFILES_DIR="$HOME/dotfiles"
MODE="${1:-}"
case "$MODE" in
    cyan)    ACCENT="#38bdf8"; RGB="56, 189, 248" ;;
    amber)   ACCENT="#f59e0b"; RGB="245, 158, 11" ;;
    emerald) ACCENT="#10b981"; RGB="16, 185, 129" ;;
    rose)    ACCENT="#f43f5e"; RGB="244, 63, 94" ;;
    *) echo "Usage: theme-switch [cyan|amber|emerald|rose]"; exit 1 ;;
esac
for f in "$DOTFILES_DIR/terminal/kitty/kitty.conf" "$DOTFILES_DIR/launcher/rofi/config.rasi" "$DOTFILES_DIR/theme/cinnamon/cinnamon.css"; do
    sed -i -E "s/#(38bdf8|f59e0b|10b981|f43f5e)/$ACCENT/g" "$f"
done
sed -i -E "s/rgba\((56, 189, 248|245, 158, 11|16, 185, 129|244, 63, 94),/rgba($RGB,/g" "$DOTFILES_DIR/theme/cinnamon/cinnamon.css"
for ext in jpg jpeg png webp; do
    [ -f "$DOTFILES_DIR/wallpapers/$MODE.$ext" ] && gsettings set org.cinnamon.desktop.background picture-uri "file://$DOTFILES_DIR/wallpapers/$MODE.$ext" && break
done
kill -SIGUSR1 $(pidof kitty) 2>/dev/null || true
gsettings set org.cinnamon.theme name "Mint-Y-Dark"
gsettings set org.cinnamon.theme name "OrenguRice"
