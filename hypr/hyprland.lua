require(os.getenv("XDG_DATA_HOME") .. "/MCALR/thm/cur/HyprCursorCurrent")
require(os.getenv("XDG_DATA_HOME") .. "/MCALR/thm/cur/HyprCurrent")
require("monitors")
require("vars")
require("env")
require("binds")
require("startup")

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.4, 1 }, { 0.4, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 1, 0.1 }, { 0.4, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 1, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.2, 0 }, { 0.1, 1 } } })
hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default",
})
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 6,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 5,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "popin 80%",
})
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 2,
    bezier = "linear",
    style = "popin 80%",
})
hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3,
    bezier = "quick",
})
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
})
hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "fade",
})
hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 2,
    bezier = "linear",
    style = "fade",
})
hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
    style = "fade",
})
hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 2,
    bezier = "almostLinear",
    style = "fade",
})

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
    no_anim = true,
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
    general = {
        gaps_in = 0,
        gaps_out = 0,
        col = {
            active_border = Background4,
            inactive_border = Background,
        },
        border_size = 4,
        allow_tearing = true,
        layout = "scrolling",
    },
    decoration = {
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = false,
        },
    },
    animations = {
        enabled = true,
    },
    misc = {
        disable_hyprland_logo = true,
    },
    input = {
        kb_layout = "us, ru",
        kb_options = "grp:win_space_toggle",
        touchpad = {
            natural_scroll = true,
            middle_button_emulation = true,
        },
    },
})

