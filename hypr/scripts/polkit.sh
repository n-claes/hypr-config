#!/usr/bin/env bash
# Start the first polkit authentication agent that is available.
# Prefers hyprpolkitagent (systemd user unit or binary), falls back to polkit-gnome.
set -u

if systemctl --user cat hyprpolkitagent.service >/dev/null 2>&1; then
    exec systemctl --user start hyprpolkitagent.service
fi

for agent in \
    hyprpolkitagent \
    /usr/lib/hyprpolkitagent/hyprpolkitagent \
    /usr/libexec/hyprpolkitagent \
    /usr/libexec/polkit-gnome-authentication-agent-1 \
    /usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1 \
    /run/current-system/sw/libexec/polkit-gnome-authentication-agent-1
do
    if command -v "$agent" >/dev/null 2>&1 || [ -x "$agent" ]; then
        exec "$agent"
    fi
done

notify-send -u critical "Polkit" "No polkit agent found: admin prompts will not appear." 2>/dev/null
exit 1
