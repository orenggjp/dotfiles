# OrenguRice — Linux Mint Dotfiles

Custom desktop environment, terminal, and shell configurations built for **Linux Mint (Cinnamon)**.

## Stack
- **Shell & Prompt:** Zsh + Starship (`shell/`, `starship.toml`)
- **Terminal:** Kitty (`terminal/kitty/`)
- **App Launcher:** Rofi (`launcher/rofi/`)
- **Desktop Theme:** Custom Cinnamon CSS (`theme/cinnamon/`)
- **Automation:** Custom symlink installer & live accent switcher (`install.sh`, `scripts/`)

## Quick Install
```bash
git clone https://github.com ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Live Theme Switching
Switch accent palettes across Kitty, Rofi, and Cinnamon CSS on the fly:
```bash
theme-switch [cyan|amber|emerald]
```
