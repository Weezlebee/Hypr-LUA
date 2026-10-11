
-- ~/.config/hypr/modules/env.lua
-- Environment Variables
-- Syntax: hl.env("KEY", "VALUE")
 
-- Cursor Settings
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
 
-- Toolkit Backends
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
 
-- XDG Specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
 
-- Qt Settings
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")
hl.env("WLR_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")
-- GPU & Drivers (Configured for AMD iGPU Primary + NVIDIA dGPU Offload)
--card1 = AMD (pci-0000:65:00.0), card0 = NVIDIA (pci-0000:64:00.0)
--hl.env("AQ_DRM_DEVICES", "/dev/dri/by-path/pci-0000\\:65\\:00.0-card") -- this is a amd change
--hl.env("LIBVA_DRIVER_NAME", "radeonsi") -- this is a amd change
--hl.env("VDPAU_DRIVER", "radeonsi") -- this is a amd change
--hl.env("__GLX_VENDOR_LIBRARY_NAME", "mesa") -- this is a amd change
 
-- Display & App Scaling
hl.env("GDK_SCALE", "2")
hl.env("GDK_DPI_SCALE", "1")
hl.env("QT_SCALE_FACTOR", "1.5")
 
-- Default Apps
hl.env("BROWSER", "LibreWolf")

--hl.env("LIBVA_DRIVER_NAME", "nvidia")
--hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
--hl.env("GBM_BACKEND", "nvidia-drm") -- Commented out to prevent AMD desktop rendering locks
