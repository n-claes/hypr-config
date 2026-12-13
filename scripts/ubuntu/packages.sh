#!/usr/bin/env bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
parse_args "$@"
require_os ubuntu

polkit_entry() {
    if has_candidate hyprpolkitagent; then
        echo "hyprpolkitagent|Polkit agent: password dialog when an app asks for admin rights"
    elif has_candidate polkit-gnome; then
        echo "polkit-gnome|Polkit agent (fallback, hyprpolkitagent not available)"
    else
        echo "policykit-1-gnome|Polkit agent (fallback, hyprpolkitagent not available)"
    fi
}

apt_group "1/6 Compositor" \
    "hyprland|Hyprland" \
    "xdg-desktop-portal-hyprland|Screen sharing and screenshots for apps (portal)" \
    "xdg-desktop-portal-gtk|File pickers and settings portal for GTK apps" \
    "qt6-wayland|Native Wayland support for Qt 6 apps" \
    "qtwayland5|Native Wayland support for Qt 5 apps" \
    "$(polkit_entry)"

apt_group "2/6 Lock, idle, wallpaper" \
    "hyprlock|Lock screen" \
    "hypridle|Idle daemon" \
    "hyprpaper|Wallpaper daemon"

apt_group "3/6 Bar and notifications" \
    "waybar|Top bar" \
    "sway-notification-center|Notification daemon (swaync)" \
    "libnotify-bin|notify-send"

apt_group "4/6 Shell, terminal, launcher" \
    "fish|Fish shell" \
    "foot|Foot terminal" \
    "fuzzel|App launcher"

apt_group "5/6 Desktop utilities" \
    "wl-clipboard|Clipboard tools" \
    "cliphist|Clipboard history" \
    "grim|Screenshot capture" \
    "slurp|Area selection for screenshots" \
    "brightnessctl|Backlight control" \
    "playerctl|Media control" \
    "pavucontrol|Audio mixer" \
    "blueman|Bluetooth manager" \
    "network-manager-gnome|nm-applet tray icon and nm-connection-editor"

apt_group "6/6 Fonts and cursor" \
    "fonts-noto-color-emoji|Colour emoji font" \
    "adwaita-icon-theme|Adwaita XCursor theme"
