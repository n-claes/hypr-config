hl.on("hyprland.start", function()
    -- Make the Wayland session visible to systemd user services and D-Bus activation
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")

    hl.exec_cmd("~/.config/hypr/scripts/polkit.sh")
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Dark mode for GTK4/libadwaita and portals
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")
end)
