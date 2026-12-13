#!/usr/bin/env bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
parse_args "$@"

heading "Config symlinks"
echo "  Links each folder of this repo into $CONFIG_HOME:"
for app in "${APPS[@]}"; do
    printf '    %-32s -> %s\n' "$CONFIG_HOME/$app" "$REPO/$app"
done
echo "  An existing folder or file is first moved to <name>.bak-$STAMP."
confirm "Create the symlinks?" || { info "Skipped."; exit 0; }

run mkdir -p "$CONFIG_HOME"
for app in "${APPS[@]}"; do
    target="$CONFIG_HOME/$app"
    if [[ -L "$target" && "$(readlink -f "$target")" == "$REPO/$app" ]]; then
        info "  $target already links here."
        continue
    fi
    if [[ -e "$target" || -L "$target" ]]; then
        run mv -- "$target" "$target.bak-$STAMP"
    fi
    run ln -s -- "$REPO/$app" "$target"
done
