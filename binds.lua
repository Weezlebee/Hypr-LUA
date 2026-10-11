-- ~/.config/hypr/modules/binds.lua

local mainMod = "ALT"

-- Standard Binds
hl.bind(mainMod .. "+Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. "+Q", hl.dsp.window.close())
hl.bind(mainMod .. "+E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. "+V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. "+B", hl.dsp.exec_cmd(menu))
hl.bind("ALT+SPACE", hl.dsp.global("quickshell:AppLauncherToggle"))
hl.bind(mainMod .. "+P", hl.dsp.window.pseudo())
hl.bind(mainMod .. "+J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. "+SHIFT+R", hl.dsp.exec_cmd("~/.config/waybar/scripts/launch.sh"))
hl.bind(mainMod .. "+SHIFT+L", hl.dsp.exec_cmd("qs ipc call lock lock"))
hl.bind(mainMod .. "+O", hl.dsp.exec_cmd("~/.config/settings/bluetooth/bluetooth.sh"))

-- Focus
hl.bind(mainMod .. "+left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. "+right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. "+up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. "+down", hl.dsp.focus({ direction = "down" }))

-- Workspaces
for i = 1, 9 do
    hl.bind(mainMod .. "+" .. tostring(i), hl.dsp.focus({ workspace = tostring(i) }))
    hl.bind(mainMod .. "+SHIFT+" .. tostring(i), hl.dsp.window.move({ workspace = tostring(i) }))
end
hl.bind(mainMod .. "+0", hl.dsp.focus({ workspace = "10" }))
hl.bind(mainMod .. "+SHIFT+0", hl.dsp.window.move({ workspace = "10" }))

-- Special Workspace (Scratchpad)
hl.bind(mainMod .. "+S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. "+SHIFT+S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse Scroll Workspaces
hl.bind(mainMod .. "+mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. "+mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Mouse Drag Window Binds
hl.bind(mainMod .. "+mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. "+mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Locked & Repeatable Binds (media keys)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Locked Binds (media playback)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Utilities & Shortcuts
hl.bind(mainMod .. "+A", hl.dsp.exec_cmd("swaync-client -t"))
hl.bind("SUPER+C", hl.dsp.exec_cmd("python ~/apps/calc-ai/main.py"))

-- Clipboard
hl.bind(mainMod .. "+SHIFT+V", hl.dsp.exec_cmd('cliphist list | rofi -dmenu -display-columns 2 -p "Clipboard" -theme /home/nathan/.config/rofi/style-1.rasi | cliphist decode | wl-copy'))

-- Screenshots
hl.bind(mainMod .. "+F3", hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/Screenshots"))
hl.bind(mainMod .. "+F4", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots"))

-- Alt + Tab Menu
hl.bind("ALT+Tab", hl.dsp.exec_cmd("snappy-switcher next"))
hl.bind("ALT+SHIFT+Tab", hl.dsp.exec_cmd("snappy-switcher prev"))

-- Brightness Keys
hl.bind("F3", hl.dsp.exec_cmd("brightnessctl --device=amdgpu_bl1 s 5%+"), { locked = true, repeating = true })
hl.bind("F2", hl.dsp.exec_cmd("brightnessctl --device=amdgpu_bl1 s 5%-"), { locked = true, repeating = true })
hl.bind("F8", hl.dsp.exec_cmd("brightnessctl --device=amdgpu_bl1 s 10%+"), { locked = true, repeating = true })
hl.bind("F7", hl.dsp.exec_cmd("brightnessctl --device=amdgpu_bl1 s 10%-"), { locked = true, repeating = true })

-- Night Mode
hl.bind("ALT+N", hl.dsp.exec_cmd("~/.config/hypr/toggle-sunset.sh"))
