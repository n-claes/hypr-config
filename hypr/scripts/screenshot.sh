#!/usr/bin/env bash
# Screenshot to ~/Pictures/Screenshots and the clipboard.
# Usage: screenshot.sh area | screen | window
# Requires: grim, slurp, wl-copy, hyprctl, notify-send.
set -u

dir="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

case "${1:-area}" in
    area)
        geom=$(slurp -b 06121880 -c 00e5ffff -s 00e5ff22 -w 2) || exit 0   # Esc cancels
        grim -g "$geom" "$file"
        ;;
    screen)
        # Monitor under the cursor
        mon=$(hyprctl monitors | awk '/^Monitor/{name=$2} /focused: yes/{print name}')
        grim ${mon:+-o "$mon"} "$file"
        ;;
    window)
        # "x,y WxH" of the active window
        geom=$(hyprctl activewindow | awk '/at:/{split($2,a,",")} /size:/{split($2,b,","); printf "%s,%s %sx%s", a[1], a[2], b[1], b[2]}')
        [ -n "$geom" ] || exit 1
        grim -g "$geom" "$file"
        ;;
    *)
        echo "usage: $(basename "$0") area|screen|window" >&2
        exit 2
        ;;
esac

if [ -s "$file" ]; then
    wl-copy --type image/png < "$file"
    notify-send -a screenshot -i "$file" "Screenshot saved" "$(basename "$file") · copied to clipboard" 2>/dev/null
fi
