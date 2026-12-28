#!/usr/bin/env bash
set -euo pipefail

CHOICE=$(printf "  Lock\n  Suspend\n  Reboot\n  Shut Down" | rofi -dmenu -i -p "Power")

case "$CHOICE" in
    *"Lock"*)      cinnamon-screensaver-command -l ;;
    *"Suspend"*)   systemctl suspend ;;
    *"Reboot"*)    systemctl reboot ;;
    *"Shut Down"*) systemctl poweroff ;;
esac
