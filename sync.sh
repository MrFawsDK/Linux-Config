#!/bin/sh
# Copy the live configs on this machine into the repo, then commit + push if anything changed.
# Usage: ./sync.sh ["commit message"]
set -e
cd "$(dirname "$0")"
C="$HOME/.config"

while read -r src dst; do
    [ -f "$src" ] && cp "$src" "$dst"
done <<LIST
$HOME/.bashrc bashrc
$HOME/.bash_profile bash_profile
$HOME/.bash_logout bash_logout
$HOME/.nanorc nanorc
$C/dolphinrc dolphinrc
$C/starship.toml starship.toml
$C/hypr/hyprland.lua hyprland.lua
$C/hypr/hyprlock.conf hyprlock.conf
$C/kitty/kitty.conf kitty.conf
$C/kitty/dracula.conf kitty-dracula.conf
$C/Code/User/settings.json vscode-settings.json
$C/waybar/config.jsonc waybar-config.jsonc
$C/waybar/Modules waybar-modules.jsonc
$C/waybar/ModulesCustom waybar-modules-custom.jsonc
$C/waybar/style.css waybar-style.css
LIST

# gitconfig is NOT synced automatically (personal name/email); copy it by hand if you want it updated.

if [ -z "$(git status --porcelain)" ]; then
    echo "Nothing changed."
    exit 0
fi
git add -A
git commit -m "${1:-Sync configs $(date +%F)}"
git push
