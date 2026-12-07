-- Core layout, borders, gaps, and miscellaneous compositor behavior

hl.config({
    general = {
        border_size = 1,
        no_border_on_floating = false,
        gaps_in = 4,
        gaps_out = 8,

        ["col.active_border"] = "rgba(7CDB9Bff)",
        ["col.inactive_border"] = "rgba(29332Cff)",

        layout = "dwindle",
        resize_on_border = true,
        extend_border_grab_area = 12,
        hover_icon_on_border = true,
        allow_tearing = false,
    },

    dwindle = {
        pseudotile = true,
        preserve_split = true,
        smart_split = false,
        smart_resizing = true,
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        vfr = true,
        vrr = 1,
        focus_on_activate = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_swallow = false,
    },

    xwayland = {
        force_zero_scaling = true,
    },

    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
})
