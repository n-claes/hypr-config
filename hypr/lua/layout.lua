hl.config({
    master = {
        new_status = "slave",
        new_on_top = true,
        mfact      = 0.5,
    },

    dwindle = {
        preserve_split       = true,
    },

    binds = {
        workspace_back_and_forth = true,
        allow_workspace_cycles   = true,
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

hl.workspace_rule({
    workspace = "s[true]",
    gaps_out = { top = 108, right = 192, bottom = 108, left = 192 }
})
