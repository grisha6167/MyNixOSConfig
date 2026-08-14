---------------------
---- KEYBINDINGS ----
---------------------

local terminal = "alacritty"
local fileManager = "alacritty -e superfile"
local menu = "noctalia msg panel-toggle launcher"
local emergencyMenu = "wofi --show drun"
local clipboard = "noctalia msg panel-toggle clipboard"

local wallpaper0 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/0.png'
local wallpaper9 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/9.png'
local wallpaper8 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/8.png'
local wallpaper7 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/7.png'
local wallpaper6 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/6.png'
local wallpaper5 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/5.png'
local wallpaper4 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/4.png'
local wallpaper3 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/3.png'
local wallpaper2 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/2.png'
local wallpaper1 = 'noctalia msg wallpaper-set DP-1 ~/nix/home-manager/modules/noctalia/media/DP-1/1.png'

local KP_1 = " + code:87"
local KP_2 = " + code:88"
local KP_3 = " + code:89"
local KP_4 = " + code:83"
local KP_5 = " + code:84"
local KP_6 = " + code:85"
local KP_7 = " + code:79"
local KP_8 = " + code:80"
local KP_9 = " + code:81"
local KP_0 = " + code:90"
local KP_PLUS = " + code:86"
local KP_MINUS = " + code:82"

local mainMod = "SUPER"

----------APPS----------
hl.bind(mainMod .. " + RETURN",   hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E",        hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Q",        hl.dsp.exec_cmd("zen"))

----------ACTIONS----------
hl.bind(mainMod .. " + R",        hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. "+ SHIFT + R", hl.dsp.exec_cmd(emergencyMenu))
hl.bind(mainMod .. " + V",        hl.dsp.exec_cmd(clipboard))
hl.bind(mainMod .. " + C",        hl.dsp.window.close())
hl.bind(mainMod .. " + code:119", hl.dsp.window.kill())
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(mainMod .. " + M",        hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind(mainMod .. " + HOME",     hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + Escape",   function()
                 hl.timer(function()
                    hl.dispatch(hl.dsp.dpms({ action = "toggle" }))
                 end, {timeout = 50, type = "oneshot"})
               end)

----------WINDOWS----------
hl.bind(mainMod .. " + H",     hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + L",     hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + J",     hl.dsp.layout("focus down"))
hl.bind(mainMod .. " + K",     hl.dsp.layout("focus up"))

hl.bind(mainMod .. " + left",  hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + right", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + down",  hl.dsp.layout("focus down"))
hl.bind(mainMod .. " + up",    hl.dsp.layout("focus up"))

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + H",    hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L",    hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + J",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + K",    hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + CONTROL + H",     hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + CONTROL + L",     hl.dsp.layout("swapcol r"))

hl.bind(mainMod .. " + CONTROL + left",  hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + CONTROL + right", hl.dsp.layout("swapcol r"))

hl.bind(mainMod .. " + comma",  hl.dsp.layout("consume"))
hl.bind(mainMod .. " + period", hl.dsp.layout("expel"))

hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -0.1"))
hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +0.1"))

hl.bind(mainMod .. " + SHIFT + F",   hl.dsp.layout("fit expand"))
hl.bind(mainMod .. " + CONTROL + F", hl.dsp.layout("fit visible"))
hl.bind(mainMod .. " + F",           hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(           "code:95",        hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + G",           hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + U",         hl.dsp.focus({ workspace = "e+0" }))
hl.bind(mainMod .. " + I",         hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.window.move({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

for i = 1, 10 do
local key = i % 10 -- 10 maps to key 0
hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(           "ALT + TAB", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + TAB",    hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

----------WALLPAPERS----------
hl.bind(mainMod .. KP_0, hl.dsp.exec_cmd(wallpaper0))
hl.bind(mainMod .. KP_9, hl.dsp.exec_cmd(wallpaper9))
hl.bind(mainMod .. KP_8, hl.dsp.exec_cmd(wallpaper8))
hl.bind(mainMod .. KP_7, hl.dsp.exec_cmd(wallpaper7))
hl.bind(mainMod .. KP_6, hl.dsp.exec_cmd(wallpaper6))
hl.bind(mainMod .. KP_5, hl.dsp.exec_cmd(wallpaper5))
hl.bind(mainMod .. KP_4, hl.dsp.exec_cmd(wallpaper4))
hl.bind(mainMod .. KP_3, hl.dsp.exec_cmd(wallpaper3))
hl.bind(mainMod .. KP_2, hl.dsp.exec_cmd(wallpaper2))
hl.bind(mainMod .. KP_1, hl.dsp.exec_cmd(wallpaper1))

----------AUDIO----------
hl.bind(
"XF86AudioRaiseVolume",
hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
{ locked = true, repeating = true }
)
hl.bind(
"XF86AudioLowerVolume",
hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
{ locked = true, repeating = true }
)
hl.bind(
"XF86AudioMute",
hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
{ locked = true, repeating = true }
)
hl.bind(
"XF86AudioMicMute",
hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + code:49",hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })


