--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
-- Ignore maximize requests from all apps. You'll probably like this.
name = "suppress-maximize-events",
match = { class = ".*" },
suppress_event = "maximize",
})


hl.window_rule({
-- Fix some dragging issues with XWayland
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
  name = "Xdg-desktop-portal-gdk",
  match = {
    class = "xdg-desktop-portal-gtk",
  },
  float = true,
})


hl.window_rule({
  name = "hyprland-share-picker",
  match = {
    class = "hyprland-share-picker"
  },
  float = true,
  size = {800, 600}
})


hl.window_rule({
  name = "flameshot",
  match = {
    class = "flameshot"
  },
  float = true
})


hl.window_rule({
name = "move-hyprland-run",
match = { class = "hyprland-run" },
move = "20 monitor_h-120",
float = true,
})


hl.window_rule({
  match = {
    class = "steam_app_553850"
  },
  confine_pointer = true
})


hl.window_rule({
  match = {
    class = "steam",
    initial_title = "Steam"
  },
  float = false
})


hl.window_rule({
  match = {
    initial_class = "steam"
  },
  float = true
})
