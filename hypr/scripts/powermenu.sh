#!/usr/bin/env bash
# Power menu through fuzzel (dmenu mode).
set -u

choice=$(printf '%s\n' \
    "  Lock" \
    "  Logout" \
    "  Suspend" \
    "  Reboot" \
    "  Shutdown" \
  | fuzzel --dmenu --prompt "power > " --lines 5 --width 22) || exit 0

case "$choice" in
    *Lock)     loginctl lock-session ;;
    *Logout)   ~/.config/hypr/scripts/hl.sh exit ;;
    *Suspend)  systemctl suspend ;;
    *Reboot)   systemctl reboot ;;
    *Shutdown) systemctl poweroff ;;
esac
