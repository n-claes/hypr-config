#!/usr/bin/env bash
# Restart waybar and reload swaync config + style.
set -u

# NixOS runs waybar through a wrapper (.waybar-wrapped)
bar='^\.?waybar(-|$)'
pkill "$bar"
while pgrep "$bar" >/dev/null; do sleep 0.1; done
setsid -f waybar >/dev/null 2>&1

swaync-client --reload-config  >/dev/null 2>&1
swaync-client --reload-css     >/dev/null 2>&1
