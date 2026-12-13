-- Floating utility windows
hl.window_rule({
    name   = "float-utilities",
    match  = { class = "^(pavucontrol|org\\.pulseaudio\\.pavucontrol|com\\.saivert\\.pwvucontrol|nm-connection-editor|blueman-manager|\\.blueman-manager-wrapped|org\\.gnome\\.Calculator|org\\.gnome\\.FileRoller|file-roller)$" },
    float  = true,
    center = true,
    size   = { "monitor_w*0.45", "monitor_h*0.55" },
})

hl.window_rule({
    name   = "float-viewers",
    match  = { class = "^(org\\.gnome\\.Loupe|eog|org\\.gnome\\.Evince|evince|org\\.gnome\\.Papers)$" },
    float  = true,
    center = true,
    size   = { "monitor_w*0.6", "monitor_h*0.75" },
})

hl.window_rule({
    name   = "float-dialogs",
    match  = { class = "^(xdg-desktop-portal-gtk|hyprpolkitagent|polkit-gnome-authentication-agent-1|org\\.kde\\.polkit-kde-authentication-agent-1)$" },
    float  = true,
    center = true,
})

-- Picture-in-Picture
hl.window_rule({
    name              = "pip",
    match             = { title = "^(Picture-in-Picture|Picture in picture)$" },
    float             = true,
    pin               = true,
    keep_aspect_ratio = true,
    size              = { "monitor_w*0.25", "monitor_h*0.25" },
    move              = { "monitor_w*0.73", "monitor_h*0.07" },
})

-- Keep the screen awake while anything is fullscreen
hl.window_rule({ match = { class = ".*" }, idle_inhibit = "fullscreen" })

-- Glass: blur behind the bar, notifications and launcher
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.1 })
hl.layer_rule({ match = { namespace = "^(swaync-control-center|swaync-notification-window)$" }, blur = true, ignore_alpha = 0.1 })
hl.layer_rule({ match = { namespace = "launcher" }, blur = true, ignore_alpha = 0.1 })
