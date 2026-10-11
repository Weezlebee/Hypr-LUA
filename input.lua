-- ~/.config/hypr/modules/input.lua

hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0.1,
        natural_scroll = true,
        scroll_factor = 0.3,

        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.3,
            disable_while_typing = false,
        },
    },
})

-- Workspace Gestures
-- Syntax: hl.gesture({ fingers = N, direction = "...", action = "..." })
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Per-device Overrides
hl.device({
    name = "M720 Triathlon",
    sensitivity = -1,
})
