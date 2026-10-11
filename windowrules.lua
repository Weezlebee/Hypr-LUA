-- ~/.config/hypr/modules/windowrules.lua

-- XWayland Settings
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Window Rules
-- Syntax: hl.window_rule({ name = "...", match = { ... }, ... })

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "move-hyprland-run",
    match = {
        class = "hyprland-run",
    },
    move = "20 monitor_h-120",
    float = true,
})

-- Layer Rules
-- Syntax: hl.layer_rule({ match = { namespace = "..." }, ... })

hl.layer_rule({
    match = {
        namespace = "swaync-control-center",
    },
    blur = true,
    ignore_alpha = 0.5,
})

hl.layer_rule({
    match = {
        namespace = "swaync-notification-window",
    },
    blur = true,
    ignore_alpha = 0.5,
})
