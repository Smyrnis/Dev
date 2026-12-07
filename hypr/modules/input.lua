
-- Keyboard (US and GR with Alt+Shift toggle) and pointer configuration

hl.config({
    input = {
        -- Keyboard layouts
        kb_layout = "us,gr",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:alt_shift_toggle",
        kb_rules = "",

        -- Keyboard repeat
        repeat_rate = 35,
        repeat_delay = 250,

        -- Mouse behavior
        follow_mouse = 1,
        mouse_refocus = true,
        float_switch_override_focus = 1,

        -- Pointer acceleration
        sensitivity = 0,
        accel_profile = "flat",

        -- Touchpad
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            tap_to_click = true,
            drag_lock = false,
        },
    },

    -- Cursor
    cursor = {
        no_warps = false,
        inactive_timeout = 5,
    },
})
