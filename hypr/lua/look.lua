local hypr = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"
local C = dofile(hypr .. "/lua/colors.lua")

hl.config({
    general = {
        border_size      = 2,
        gaps_in          = 6,
        gaps_out         = 8,
        resize_on_border = true,
        col = {
            active_border   = C.border_active,
            inactive_border = C.border_inactive,
        },
        layout = "master",
    },

    decoration = {
        rounding = 10,

        active_opacity     = 1.0,
        inactive_opacity   = 0.9,
        fullscreen_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.1,
        dim_special  = 0.8,

        -- Soft cyan glow around the focused window
        shadow = {
            enabled        = true,
            range          = 12,
            render_power   = 2,
            color          = C.shadow_active,
            color_inactive = C.shadow_inactive,
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = true,
            popups            = true,
        },
    },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        force_default_wallpaper  = 0,
        -- vfr moved to debug.vfr in 0.57 and defaults to on; not set here.
        mouse_move_enables_dpms  = true,
        key_press_enables_dpms   = true,
        enable_swallow           = true,
        swallow_regex            = "^(foot)$",
        focus_on_activate        = false,
    },

    cursor = {
        enable_hyprcursor = false,
        no_hardware_cursors = 1,
    },

    ecosystem = {
        no_update_news  = true,
        no_donation_nag = true,
    },
})
