-- ~/.config/hypr/modules/decoration.lua

hl.config({
    general = {
        gaps_in = 7.5,
        gaps_out = 15,
        border_size = 1,

        col = {
            active_border = "rgb(665c54)",
            inactive_border = "rgb(3c3836)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 20,
        rounding_power = 10,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 15,
            render_power = 3,
            color = "rgba(0a0a0add)",
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.1696,
        },
    },
})
