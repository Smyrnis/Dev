-- Keyboard (US and GR with Alt+Shift toggle) and pointer conf

hl.config({
    input ={
        kb_layout = "us.gr",
        kb_variant = ",",
        kb_model = "",
        kb_options = "grp:alt_shift_toggle",
        kb_rules = "",
        
        repeat_rate = 35,
        repeat_delay = 250,
        
        follow_mouse = 1,
        mouse_refocus = true,
        float_switch_override_focus = 1,
        
        sensitivity = 0,
        accel_profile = "float",
        
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            tap_to_click = true,
            drag_lock = false,
        },
    },
    cursor = {
        no_wraps = false,
        inactive_timeout = 5,
    },
})
