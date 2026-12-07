-- Session startup services and daemons

local scripts_dir = os.getenv("HOME") .. "/.config/hypr/scripts"

hl.on("hyprland.start", function()
    -- Portal and DBus environment sync
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Authentication agent (Arch Linux polkit-gnome or hyprpolkitagent)
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Core desktop services
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hypridle")

    -- Wallpaper initialization
    hl.exec_cmd(scripts_dir .. "/wallpaper.sh")

    -- Clipboard history watchers (text + images)
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
