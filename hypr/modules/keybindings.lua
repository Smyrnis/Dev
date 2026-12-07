-- Keybindings for Smyrnis Desktop (Hyprland 0.57.0)

local mod = "SUPER"

local terminal = "ghostty"
local file_manager = "dolphin"
local launcher_drun = "rofi -show drun"
local launcher_run = "rofi -show run"
local launcher_window = "rofi -show window"
local browser = "firefox"

local scripts_dir = os.getenv("HOME") .. "/.config/hypr/scripts"

-- Core applications
hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "Open terminal" })
hl.bind(mod .. " + E", hl.dsp.exec_cmd(file_manager), { description = "Open file manager" })
hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser), { description = "Open browser" })
hl.bind(mod .. " + D", hl.dsp.exec_cmd(launcher_drun), { description = "Application launcher" })
hl.bind(mod .. " + R", hl.dsp.exec_cmd(launcher_run), { description = "Command runner" })
hl.bind(mod .. " + Tab", hl.dsp.exec_cmd(launcher_window), { description = "Window switcher" })

-- Session & lock
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
hl.bind(mod .. " + SHIFT + E", hl.dsp.exit(), { description = "Exit Hyprland" })
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload && pkill -SIGUSR2 waybar"), {
    description = "Reload Hyprland and Waybar",
})

-- Window management
hl.bind(mod .. " + Q", hl.dsp.window.close(), { description = "Close active window" })
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }), {
    description = "Toggle floating / tiled state",
})
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }), {
    description = "Toggle fullscreen",
})
hl.bind(mod .. " + C", hl.dsp.window.center(), { description = "Center floating window" })
hl.bind(mod .. " + P", hl.dsp.window.pin(), { description = "Pin floating window across workspaces" })
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle dwindle split" })

-- Cycle & raise windows (works cleanly in floating-first workflow)
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { description = "Cycle next window and bring to front" })

hl.bind("ALT + SHIFT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_prev())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { description = "Cycle previous window and bring to front" })

-- Focus movement (Arrow keys & Vim keys)
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Move active window
hl.bind(mod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

-- Resize active window (repeatable while held)
hl.bind(mod .. " + CTRL + left", hl.dsp.window.resize({ x = -40, y = 0 }), { repeat_bind = true })
hl.bind(mod .. " + CTRL + right", hl.dsp.window.resize({ x = 40, y = 0 }), { repeat_bind = true })
hl.bind(mod .. " + CTRL + up", hl.dsp.window.resize({ x = 0, y = -40 }), { repeat_bind = true })
hl.bind(mod .. " + CTRL + down", hl.dsp.window.resize({ x = 0, y = 40 }), { repeat_bind = true })

-- Workspaces 1..10
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Special scratchpad workspace
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:scratchpad" }))

-- Mouse move & resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots (Grim + Slurp + wl-clipboard)
hl.bind("Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh area"), {
    description = "Screenshot selected area",
})
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh full"), {
    description = "Screenshot full screen",
})
hl.bind("CTRL + Print", hl.dsp.exec_cmd(scripts_dir .. "/screenshot.sh window"), {
    description = "Screenshot active window",
})

-- Clipboard history (Cliphist + Rofi)
hl.bind(mod .. " + SHIFT + V", hl.dsp.exec_cmd(scripts_dir .. "/clipboard.sh"), {
    description = "Clipboard history",
})

-- Audio & Media controls (WirePlumber / PipeWire + Playerctl)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), {
    locked = true,
    repeat_bind = true,
})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {
    locked = true,
    repeat_bind = true,
})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {
    locked = true,
})
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {
    locked = true,
})

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), { locked = true })

-- Brightness controls (optional laptop support via brightnessctl)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"), {
    locked = true,
    repeat_bind = true,
})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), {
    locked = true,
    repeat_bind = true,
})
