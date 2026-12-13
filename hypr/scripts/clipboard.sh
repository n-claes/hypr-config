#!/usr/bin/env bash
set -u

pick=$(cliphist list | fuzzel --dmenu --prompt "clip > " --width 60) || exit 0
printf '%s' "$pick" | cliphist decode | wl-copy
