#!/usr/bin/env bash
set -euo pipefail

CHOICE=$(printf "    Cyan Slate\n    Warm Amber\n    Emerald Forest\n    Crimson Rose\n    Capricornus Cosmos" | rofi -dmenu -i -p "Theme")

case "$CHOICE" in
    *"Cyan Slate"*)         "$HOME/.local/bin/theme-switch" cyan ;;
    *"Warm Amber"*)         "$HOME/.local/bin/theme-switch" amber ;;
    *"Emerald Forest"*)     "$HOME/.local/bin/theme-switch" emerald ;;
    *"Crimson Rose"*)       "$HOME/.local/bin/theme-switch" rose ;;
    *"Capricornus Cosmos"*) "$HOME/.local/bin/theme-switch" cosmos ;;
esac
