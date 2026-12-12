#!/usr/bin/env bash
# Small rofi power menu for the waybar arch-logo click handle.
set -euo pipefail

reboot='󰜉  Reboot'
shutdown='󰐥  Shutdown'
cancel='󰅖  Cancel'

choice=$(printf '%s\n%s\n%s' "$reboot" "$shutdown" "$cancel" \
    | rofi -dmenu -i -p "Power" -theme-str 'window {width: 280px;} listview {lines: 3;}')

case "$choice" in
    "$reboot")   systemctl reboot ;;
    "$shutdown") systemctl poweroff ;;
    *) exit 0 ;;
esac
