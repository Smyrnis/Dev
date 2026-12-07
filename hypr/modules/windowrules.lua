
-- Window Rules

-- Make all application windows floating
hl.window_rule({
    name = "all-windows-floating",
    match = {
        class = ".*",
    },
    float = true,
})
