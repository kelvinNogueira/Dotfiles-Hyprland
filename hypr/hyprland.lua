--     __  ___          _ __             
--    /  |/  /__  ___  (_) /____  _______
--   / /|_/ / _ \/ _ \/ / __/ _ \/ __(_-<
--  /_/  /_/\___/_//_/_/\__/\___/_/ /___/

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@59.99600",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "preferred",
    position = "auto",
    scale    = "1",
    mirror   = "eDP-1",
})


--     __  ___       ___                                 
--    /  |/  /_ __  / _ \_______  ___ ________ ___ _  ___
--   / /|_/ / // / / ___/ __/ _ \/ _ `/ __/ _ `/  ' \(_-<
--  /_/  /_/\_, / /_/  /_/  \___/\_, /_/  \_,_/_/_/_/___/
--         /___/                /___/                    

local terminal    = "kitty"
local fileManager = "thunar"
local browser     = "brave"


--     ___       __       ______           __ 
--    / _ |__ __/ /____  / __/ /____ _____/ /_
--   / __ / // / __/ _ \_\ \/ __/ _ `/ __/ __/
--  /_/ |_\_,_/\__/\___/___/\__/\_,_/_/  \__/               

hl.on("hyprland.start", function () 
hl.exec_cmd("noctalia")
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'Moe-Dark'")
hl.exec_cmd("steam")
end)


--     ____         _                              __    _   __         _      __   __      
--    / __/__ _  __(_)______  ___  __ _  ___ ___  / /_  | | / /__ _____(_)__ _/ /  / /__ ___
--   / _// _ \ |/ / / __/ _ \/ _ \/  ' \/ -_) _ \/ __/  | |/ / _ `/ __/ / _ `/ _ \/ / -_|_-<
--  /___/_//_/___/_/_/  \___/_//_/_/_/_/\__/_//_/\__/   |___/\_,_/_/ /_/\_,_/_.__/_/\__/___/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


--     ___                _         _             
--    / _ \___ ______ _  (_)__ ___ (_)__  ___  ___
--   / ___/ -_) __/  ' \/ (_-<(_-</ / _ \/ _ \(_-<
--  /_/   \__/_/ /_/_/_/_/___/___/_/\___/_//_/___/

hl.config({
   ecosystem = {
     enforce_permissions = true,
   },
})

hl.permission("^/usr/bin/noctalia$", "screencopy", "allow")
hl.permission("^hl-virtual-keyboard-noctalia$", "keyboard", "allow")

--     __             __                  __  ____    ____
--    / /  ___  ___  / /__  ___ ____  ___/ / / __/__ / / /
--   / /__/ _ \/ _ \/  '_/ / _ `/ _ \/ _  / / _// -_) / / 
--  /____/\___/\___/_/\_\  \_,_/_//_/\_,_/ /_/  \__/_/_/  

-- Config

hl.config({ dwindle   = { preserve_split = true }})
hl.config({ master    = { new_status = "master" }})
hl.config({ scrolling = { fullscreen_on_one_column = true }})
hl.config({

  general = {
    gaps_in = 5,
    gaps_out = 5,
    
  },

  decoration = {
    rounding = 20,
    rounding_power = 2,

    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = 0xee1a1a1a,
    },

    blur = {
      enabled = true,
      xray = true,
      size = 3,
      passes = 2,
      vibrancy = 0.1696,
    },
    
  },
})

-- Noctalia Layer Animations

hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  
})

hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
  
})

-- Curves

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("workspaceBounce",{ type = "bezier", points = { {0.20, 0.86}, {0.30, 1.035}}})

-- Springs

hl.curve("easy",    { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })
hl.curve("winIn",   { type = "spring", mass = 1, stiffness = 350, dampening = 35 })
hl.curve("winOut",  { type = "spring", mass = 1, stiffness = 320, dampening = 32 })
hl.curve("winMove", { type = "spring", mass = 1, stiffness = 300, dampening = 30 })

-- Animations

hl.animation({ leaf = "windowsIn", enabled = true, speed = 2, spring = "winIn", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, spring = "winOut", style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2, spring = "winMove", style = "slide" })

hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })

hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "workspaces",    enabled = true,  speed = 3,    bezier = "workspaceBounce", style = "slide" })

hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })


--     __  ____        
--    /  |/  (_)__ ____
--   / /|_/ / (_-</ __/
--  /_/  /_/_/___/\__/ 
                   
hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


--     ____               __ 
--    /  _/__  ___  __ __/ /_
--   _/ // _ \/ _ \/ // / __/
--  /___/_//_/ .__/\_,_/\__/ 
--          /_/              

hl.config({
    input = {
        kb_layout  = "br",
        kb_variant = "abnt2",
        kb_model   = "pc105",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false
        }
    }
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })


--     __ __         __   _         ___             
--    / //_/__ __ __/ /  (_)__  ___/ (_)__  ___ ____
--   / ,< / -_) // / _ \/ / _ \/ _  / / _ \/ _ `(_-<
--  /_/|_|\__/\_, /_.__/_/_//_/\_,_/_/_//_/\_, /___/
--           /___/                        /___/     

-- Set Locals Keys
local mainMod = "SUPER"         -- Sets "Windows" key as main modifier
local META = "SUPER + SHIFT_L"  -- Sets "Copilot" key as Meta Key
local ipc = "noctalia msg "      -- Sets ipc for Noctalia

local closeWindowBind = hl.bind("ALT + F4", hl.dsp.window.close()) -- Close window

-- Specific Keys
hl.bind(META, hl.dsp.exec_cmd(browser                                                               ))  -- Sets "Copilot" key to open the Browser
hl.bind("XF86Launch7", hl.dsp.exec_cmd(fileManager                                                  ))  -- Sets "MiniTela" key to open the File Manager
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output -m active -o /home/kelvin/Imagens/Screenshots" ))  -- Sets "PrtSc" key to take a Screenshot
hl.bind("XF86Launch8", hl.dsp.exec_cmd("noctalia msg panel-toggle session"                          ))  -- Sets "Launcher" key to open the Session Menu

-- Principal Keybinds
hl.bind("CTRL + ALT + T ",       hl.dsp.exec_cmd     (terminal            ))  -- Open Terminal
hl.bind(mainMod .. " + V",      hl.dsp.window.float ({ action = "toggle" }))  -- Active "Float" Window
hl.bind(mainMod .. " + J",      hl.dsp.layout       ("togglesplit"        ))  -- Change windows layout
hl.bind(mainMod .. " + W",      hl.dsp.exec_cmd     ("skwd-wall-v2"       ))  -- Change Wallpaper (skwd-wall)

hl.bind(mainMod .. " + " .. "ALT" .. " + F", function()                       -- Minimize Window (A.K.A Stack Window Manager)
    hl.dispatch(hl.dsp.window.float({ action = "set" }))
    hl.dispatch(hl.dsp.window.resize({ x = 900, y = 600 }))
    hl.dispatch(hl.dsp.window.center())
end )

-- Noctalia Keybinds
hl.bind(mainMod .. " + SPACE",  hl.dsp.exec_cmd     (ipc .. "panel-toggle launcher"      ))  -- Open the Launcher
hl.bind(mainMod .. " + C",      hl.dsp.exec_cmd     (ipc .. "panel-toggle control-center"))  -- Open the Control Center
hl.bind(mainMod .. " + comma",  hl.dsp.exec_cmd     (ipc .. "settings-toggle"            ))  -- Open the Settings Menu
hl.bind("PRINT",                hl.dsp.exec_cmd     (ipc .. "screenshot-region"          ))  -- Screenshot

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left"  }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up"    }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down"  }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + CONTROL + [0-9]
for workspace = 1, 10 do
    local key = workspace % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = workspace}))
    hl.bind(mainMod .. " + CONTROL + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",           hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })  -- Raise Volume (5%)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })  -- Lower Volume (5%)
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })  -- Mute Audio
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })  -- Mute Mic

-- Brightness
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl s 1%+"),                            { locked = true, repeating = true })  -- Raise Brightness (5%) 
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl s 1%-"),                            { locked = true, repeating = true })  -- Lower Brightness (5%)

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("noctalia msg media next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("noctalia msg media toggle"),     { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("noctalia msg media previous"),   { locked = true })


--   _      ___         __                              __  _      __         __                            
--  | | /| / (_)__  ___/ /__ _    _____   ___ ____  ___/ / | | /| / /__  ____/ /__ ___ ___  ___ ________ ___
--  | |/ |/ / / _ \/ _  / _ \ |/|/ (_-<  / _ `/ _ \/ _  /  | |/ |/ / _ \/ __/  '_/(_-</ _ \/ _ `/ __/ -_|_-<
--  |__/|__/_/_//_/\_,_/\___/__,__/___/  \_,_/_//_/\_,_/   |__/|__/\___/_/ /_/\_\/___/ .__/\_,_/\__/\__/___/
--                                                                                  /_/   

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({ match = { class = "code" },                            opacity = "0.80" })
hl.window_rule({ match = { class = "thunar" },                          opacity = "0.80" })
hl.window_rule({ match = { class = "org.prismlauncher.PrismLauncher" }, opacity = "0.80" })
hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false }, no_focus = true })
hl.window_rule({ match = { class = "hyprland-run" },   move = "20 monitor_h-120", float = true })
hl.window_rule({ match = { class = "dev.noctalia.Noctalia" }, float = true, size = { 1280, 920 } })

hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true })
-- For Noctalia Color templates
require("noctalia").apply_theme()

-- Added by Hyprland Settings (Noctalia plugin): loads the file its panel writes.
-- Move it up if a later block here must win over the panel.
require("hyprland-settings")
