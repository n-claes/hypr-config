#!/usr/bin/env bash
# Checks that a TTY login unlocks the GNOME keyring.

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
parse_args "$@"
require_os ubuntu

heading "GNOME keyring on TTY login"
if grep -qs pam_gnome_keyring /etc/pam.d/login; then
    info "/etc/pam.d/login already unlocks the GNOME keyring."
    exit 0
fi
cat <<'NOTE'
  /etc/pam.d/login has no pam_gnome_keyring lines, so a TTY login leaves the
  login keyring locked. Must be unlocked for SSO.
  Add these to /etc/pam.d/login:

    auth     optional  pam_gnome_keyring.so             # after "@include common-auth"
    session  optional  pam_gnome_keyring.so auto_start  # after "@include common-session"
NOTE
