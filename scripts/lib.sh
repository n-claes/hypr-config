#!/usr/bin/env bash

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
APPS=(hypr waybar swaync fuzzel foot fish)
DRY_RUN="${DRY_RUN:-0}"
STAMP="${STAMP:-$(date +%Y%m%d-%H%M%S)}"
export DRY_RUN STAMP

# output
heading() { printf '\n\033[1;36m== %s ==\033[0m\n' "$*"; }
info()    { printf '\033[0;36m%s\033[0m\n' "$*"; }
warn()    { printf '\033[1;33m! %s\033[0m\n' "$*" >&2; }

run() {
    if (( DRY_RUN )); then
        printf '  [dry-run]'; printf ' %q' "$@"; printf '\n'
    else
        "$@"
    fi
}

confirm() {
    local reply=""
    if (( DRY_RUN )); then
        printf '%s [y/N] (dry-run)' "$1"
        return 0
    fi
    read -r -p "$1 [y/N] " reply || true
    [[ "$reply" =~ ^[Yy]([Ee][Ss])?$ ]]
}

usage() {
    awk 'NR == 1 && /^#!/ { next } /^#/ { sub(/^# ?/, ""); print; next } { exit }' "$0"
}

parse_args() {
    local arg
    for arg in "$@"; do
        case "$arg" in
            --dry-run) DRY_RUN=1 ;;
            -h|--help) usage; exit 0 ;;
            *) echo "Unknown argument: $arg" >&2; usage >&2; exit 2 ;;
        esac
    done
    export DRY_RUN
}

detect_os() {
    OS_ID="$(. /etc/os-release && echo "${ID:-unknown}")"
}

require_os() {
    detect_os
    if [[ "$OS_ID" != "$1" ]]; then
        warn "This step is for $1 only (detected: $OS_ID)."
        exit 1
    fi
}
