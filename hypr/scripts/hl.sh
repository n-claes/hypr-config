#!/usr/bin/env bash
# Hyprland 0.53 (Ubuntu) uses `hyprctl dispatch <name> <args>`;
# Hyprland 0.55+ (Lua config, NixOS) uses `hyprctl dispatch '<lua expression>'`.
set -u

dispatch() {
    # $1 = legacy form, $2 = Lua form
    local out
    out=$(hyprctl dispatch $1 2>&1)
    if [ "$out" != "ok" ]; then
        hyprctl dispatch "$2" >/dev/null 2>&1
    fi
}

case "${1:-}" in
    dpms-on)  dispatch "dpms on"  'hl.dsp.dpms({ action = "enable" })' ;;
    dpms-off) dispatch "dpms off" 'hl.dsp.dpms({ action = "disable" })' ;;
    exit)
        if command -v hyprshutdown >/dev/null 2>&1; then
            hyprshutdown
        else
            dispatch "exit" 'hl.dsp.exit()'
        fi
        ;;
    *)
        echo "usage: $(basename "$0") dpms-on|dpms-off|exit" >&2
        exit 2
        ;;
esac
