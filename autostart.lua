-- ~/.config/hypr/modules/autostart.lua

-- Autostart commands (run once when Hyprland starts)
hl.on("hyprland.start", function()
    -- CRITICAL FIX: Share Wayland environment with systemd/D-Bus so sleep works
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Your custom scripts and daemons
    hl.exec_cmd("./.config/quickshell/reload.sh")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("~/.config/hypr/airpods-connect.sh")
    hl.exec_cmd("~/.config/hypr/airpods-notify.sh")
    hl.exec_cmd("~/.config/hypr/airpods-watcher.sh")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    hl.exec_cmd("wl-clip-persist --clipboard regular")
    
    hl.exec_cmd("snappy-switcher --daemon")
    hl.exec_cmd("playerctld daemon")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")

    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("sh -c 'echo on | sudo tee /sys/bus/usb/devices/usb*/power/control'")
end)

