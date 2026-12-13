#!/usr/bin/env bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/scripts/lib.sh"
parse_args "$@"
detect_os

S="$REPO/scripts"

case "$OS_ID" in
    ubuntu|nixos) ;;
    *) echo "Unsupported OS '$OS_ID'. Supported: ubuntu, nixos." >&2; exit 1 ;;
esac
info "Detected OS: $OS_ID   Repo: $REPO"
(( DRY_RUN )) && info "Dry run"

case "$OS_ID" in
    ubuntu)
        "$S/ubuntu/apt-update.sh"
        "$S/ubuntu/packages.sh"
        "$S/ubuntu/nerd-font.sh"
        "$S/symlinks.sh"
        "$S/ubuntu/keyring.sh"
        heading "Done"
        ;;
    nixos)
        "$S/symlinks.sh"
        heading "Done"
        ;;
esac
