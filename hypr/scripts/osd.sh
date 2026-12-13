#!/usr/bin/env bash
# Requires: wpctl (PipeWire), brightnessctl, notify-send (libnotify).
set -u

notify() {
    # $1 = icon, $2 = title, $3 = value 0-100 (optional)
    local args=(-a osd -u low -t 1200 -h string:x-canonical-private-synchronous:osd -i "$1")
    [ -n "${3:-}" ] && args+=(-h "int:value:$3")
    notify-send "${args[@]}" "$2" 2>/dev/null
}

volume() {
    # prints "<percent> <muted:0|1>"
    wpctl get-volume "$1" | awk '{ printf "%d %d\n", $2*100+0.5, ($3=="[MUTED]") }'
}

case "${1:-}" in
    volume-up|volume-down|volume-mute)
        case "$1" in
            volume-up)   wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+ ;;
            volume-down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
            volume-mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
        esac
        read -r pct muted < <(volume @DEFAULT_AUDIO_SINK@)
        if [ "$muted" = 1 ]; then
            notify audio-volume-muted "Volume muted" 0
        else
            notify audio-volume-high "Volume ${pct}%" "$pct"
        fi
        ;;
    mic-mute)
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
        read -r pct muted < <(volume @DEFAULT_AUDIO_SOURCE@)
        if [ "$muted" = 1 ]; then
            notify microphone-sensitivity-muted "Microphone muted"
        else
            notify microphone-sensitivity-high "Microphone on"
        fi
        ;;
    brightness-up|brightness-down)
        [ "$1" = brightness-up ] && step="5%+" || step="5%-"
        brightnessctl -q -e4 -n2 set "$step"
        pct=$(( $(brightnessctl get) * 100 / $(brightnessctl max) ))
        notify display-brightness "Brightness ${pct}%" "$pct"
        ;;
    *)
        echo "usage: $(basename "$0") volume-up|volume-down|volume-mute|mic-mute|brightness-up|brightness-down" >&2
        exit 2
        ;;
esac
