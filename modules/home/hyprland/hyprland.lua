require("binds")

hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 6,
        gaps_out = 8,

        border_size = 2,
        resize_on_border = true,
    }
})

hl.config({
    cursor = {
        no_hardware_cursors = 2,
        enable_hyprcursor = false,
        warp_on_change_workspace = 2,
        no_warps = true,
    }
})

hl.config({
    dwindle = {
        preserve_split = true,
        force_split = 2,
    }
})

hl.config({
    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size = 5,
            passes = 3,
            ignore_opacity = false,
            new_optimizations = true,
        },
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
        },
    },
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

hl.config({
    input = {
        kb_layout = "us",
        kb_options = "caps:escape",
        numlock_by_default = true,
        repeat_delay = 300,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            scroll_factor = 0.8,
        },
    },
})

hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = "1" })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
