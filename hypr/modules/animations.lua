
-- Crisp, restrained transitions without overshoot or visual clutter

hl.config({
    animations = {
        enabled = true,
        workspace_wraparound = false,
    },
})

-- Custom bezier curves
hl.curve("smyrnis_ease", {
    type = "bezier",
    points = {
        { 0.22, 1.0 },
        { 0.36, 1.0 },
    },
})

hl.curve("smyrnis_linear", {
    type = "bezier",
    points = {
        { 0.0, 0.0 },
        { 1.0, 1.0 },
    },
})

-- Window opening
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 2.2,
    bezier = "smyrnis_ease",
    style = "popin 92%",
})

-- Window closing
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.8,
    bezier = "smyrnis_ease",
    style = "popin 92%",
})

-- Window movement and resizing
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 2.0,
    bezier = "smyrnis_ease",
})

-- General fading
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2.0,
    bezier = "smyrnis_linear",
})

-- Border transitions
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2.5,
    bezier = "smyrnis_linear",
})

-- Workspace transitions
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2.4,
    bezier = "smyrnis_ease",
    style = "slidefade 12%",
})

-- Layer animations
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 1.8,
    bezier = "smyrnis_ease",
    style = "fade",
})
