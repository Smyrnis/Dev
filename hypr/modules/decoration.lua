-- Square corners , subtle shadow , restrained transparency

hl.config({
    decoration = {
        rounding = 0,
        rounding_power = 2.0,
        
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.0,
        
        dim_inactive = false,
        
        shadow = {
            enabled = true,
            range = 8,
            render_power = 2,
            sharp = false,
            ignore_window = true,
            color = "rgba(0D0D0D99)",
            color_inactive = "rgba(0D0D0D55)",
            offset = { 0, 2 },
        },
        
        blur = {
            enabled = false,
            size = 4,
            passes = 1,
            new_optimizations = true,
        },
    },
})
