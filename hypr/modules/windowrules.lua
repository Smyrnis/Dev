-- Window Rules

-- Make all applications 
h1.window_rule({
    name = "all-windows-floating",
    match = {
        class = ".*",
    },
    float = true,
})
