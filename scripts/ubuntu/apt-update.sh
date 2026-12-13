#!/usr/bin/env bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
parse_args "$@"
require_os ubuntu

heading "Package lists"
if confirm "Run 'sudo apt update'?"; then
    run sudo apt update
else
    info "Skipped."
fi
