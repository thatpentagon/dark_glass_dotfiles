
-- ==========================================
--          DARK GLASS HYPRLAND
-- ==========================================

------------------
---- MONITORS ----
------------------

hl.monitor({
    output = "",
    mode = "1920x1080@60",
    position = "auto",
    scale = 1.0,
})
---------------------
---- PROGRAMS -------
---------------------

local terminal = "kitty"
local fileManager = "dolphin"
local menu = "hyprlauncher"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("mako")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- APPEARANCE -------
-----------------------

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 4,
        border_size = 2,

        col = {
            active_border = "rgba(dedeeaff)",
            inactive_border = "rgba(41414aaa)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 0,
        rounding_power = 3,

        active_opacity = 0.94,
        inactive_opacity = 0.82,

        shadow = {
            enabled = true,
            range = 20,
            render_power = 4,
            color = "rgba(00000066)",
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            vibrancy = 0.18,
        },
    },

    animations = {
        enabled = true,
    },
})

-----------------------
---- ANIMATIONS -------
-----------------------

hl.curve("glassEase", {
    type = "bezier",
    points = {
        {0.16, 1},
        {0.3, 1},
    },
})

hl.curve("glassLinear", {
    type = "bezier",
    points = {
        {0, 0},
        {1, 1},
    },
})

hl.curve("glassSpring", {
    type = "spring",
    mass = 1,
    stiffness = 238.1191,
    damping = 24.21279333,
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 7,
    bezier = "default",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "glassEase",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 5,
    spring = "glassSpring",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4,
    spring = "glassSpring",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 3,
    bezier = "glassLinear",
    style = "popin 90%",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 3,
    bezier = "glassEase",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 3,
    bezier = "glassLinear",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 3,
    bezier = "glassEase",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 4,
    bezier = "glassEase",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 3,
    bezier = "glassEase",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 3,
    bezier = "glassEase",
    style = "fade",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 6,
    bezier = "glassEase",
})

-----------------------
---- LAYOUTS ----------
-----------------------

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
---- MISC ------
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---- SWAY INSPIRED --
---------------------

local mainMod = "SUPER"

-- Applications
-- Zrzut całego monitora
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m output"))

-- Zrzut aktywnego okna
hl.bind("SUPER + Print", hl.dsp.exec_cmd("hyprshot -m window"))

-- Zrzut wybranego obszaru
hl.bind("SUPER + SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m region"))

-- Terminal
hl.bind(mainMod .. " + RETURN",
    hl.dsp.exec_cmd(terminal)
)

-- Application launcher
hl.bind(mainMod .. " + D",
    hl.dsp.exec_cmd(menu)
)

-- File manager
hl.bind(mainMod .. " + SHIFT + F",
    hl.dsp.exec_cmd(fileManager)
)

-- Window management

-- Close focused window
hl.bind(mainMod .. " + SHIFT + Q",
    hl.dsp.window.close()
)

-- Toggle floating
hl.bind(mainMod .. " + SPACE",
    hl.dsp.window.float({ action = "toggle" })
)

-- Fullscreen
hl.bind(mainMod .. " + F",
    hl.dsp.exec_cmd("hyprctl dispatch fullscreen")
)

-- Reload configuration
hl.bind(mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprctl reload")
)

-- Exit Hyprland
hl.bind(mainMod .. " + SHIFT + E",
    hl.dsp.exec_cmd("hyprctl dispatch exit")
)

-- Focus movement

hl.bind(mainMod .. " + LEFT",
    hl.dsp.focus({ direction = "left" })
)

hl.bind(mainMod .. " + RIGHT",
    hl.dsp.focus({ direction = "right" })
)

hl.bind(mainMod .. " + UP",
    hl.dsp.focus({ direction = "up" })
)

hl.bind(mainMod .. " + DOWN",
    hl.dsp.focus({ direction = "down" })
)

-- Move windows

hl.bind(mainMod .. " + SHIFT + LEFT",
    hl.dsp.exec_cmd("hyprctl dispatch movewindow l")
)

hl.bind(mainMod .. " + SHIFT + RIGHT",
    hl.dsp.exec_cmd("hyprctl dispatch movewindow r")
)

hl.bind(mainMod .. " + SHIFT + UP",
    hl.dsp.exec_cmd("hyprctl dispatch movewindow u")
)

hl.bind(mainMod .. " + SHIFT + DOWN",
    hl.dsp.exec_cmd("hyprctl dispatch movewindow d")
)

-- Workspaces

for i = 1, 10 do
    local key = i % 10

    -- Switch workspace
    hl.bind(mainMod .. " + " .. key,
        hl.dsp.focus({ workspace = i })
    )

    -- Move window to workspace
    hl.bind(mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i })
    )
end

-- Scratchpad

hl.bind(mainMod .. " + MINUS",
    hl.dsp.workspace.toggle_special("magic")
)

hl.bind(mainMod .. " + SHIFT + MINUS",
    hl.dsp.window.move({ workspace = "special:magic" })
)

-- Workspace scrolling

hl.bind(mainMod .. " + mouse_down",
    hl.dsp.focus({ workspace = "e+1" })
)

hl.bind(mainMod .. " + mouse_up",
    hl.dsp.focus({ workspace = "e-1" })
)

-- Mouse window management

hl.bind(mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

hl.bind(mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- Multimedia

hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind("XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)

-------------------------
---- MEDIA CONTROLS ----
-------------------------

hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    { locked = true, repeating = true }
)

hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind("XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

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
})

hl.window_rule({
    name = "move-hyprland-run",
    match = {
        class = "hyprland-run",
    },
    move = "20 monitor_h-120",
    float = true,
})
