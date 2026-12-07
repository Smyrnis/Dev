-- Crisp, restrained transitions without overshoot or visual clutter

hl.config({
    animations = {
        enabled = true,
        workspace_wraparound = false,
    },
})

hl.curve("smyrnis_ease", {
    type = "bezier",
    points = { { 0.22, 1.0 }, { 0.36, 1.0 } },
})

hl.curve("smyrnis_linear", {
    type = "bezier",
    points = { { 0.0, 0.0 }, { 1.0, 1.0 } },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 2.2,
    curve = "smyrnis_ease",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.8,
    curve = "smyrnis_ease",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 2.0,
    curve = "smyrnis_ease",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2.0,
    curve = "smyrnis_linear",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2.5,
    curve = "smyrnis_linear",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2.4,
    curve = "smyrnis_ease",
    style = "slidefade 12%",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 1.8,
    curve = "smyrnis_ease",
    style = "fade",
})
