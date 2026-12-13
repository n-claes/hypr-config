#!/usr/bin/env bash
# Downloads JetBrainsMono Nerd Font from the official GitHub release into
# ~/.local/share/fonts. On NixOS, nixos/hyprland.nix provides the font.

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
parse_args "$@"
require_os ubuntu

NERD_FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz"
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNerdFont"

heading "JetBrainsMono Nerd Font"
echo "  Downloads the official release from GitHub:"
echo "    $NERD_FONT_URL"
echo "  Extracts it to $FONT_DIR and refreshes the font cache (fc-cache)."
echo "  Used by waybar, swaync, fuzzel, foot and hyprlock for text and icons."
if fc-list 2>/dev/null | grep -qi 'JetBrainsMono Nerd Font'; then
    info "Already installed (found by fc-list)."
    confirm "Download and reinstall?" || exit 0
else
    confirm "Download and install the font?" || { info "Skipped."; exit 0; }
fi

tmp="${TMPDIR:-/tmp}/jbm-nerd-font-$STAMP"
run mkdir -p "$tmp" "$FONT_DIR"
run curl -fL --proto '=https' -o "$tmp/JetBrainsMono.tar.xz" "$NERD_FONT_URL"
run tar -xJf "$tmp/JetBrainsMono.tar.xz" -C "$FONT_DIR"
run rm -rf "$tmp"
run fc-cache -f "$FONT_DIR"
