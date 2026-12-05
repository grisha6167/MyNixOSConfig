hl.workspace_rule({ workspace = 10, monitor = "HDMI-A-1"})
hl.workspace_rule({ workspace = 1, monitor = "DP-1"})
hl.workspace_rule({ workspace = 2, monitor = "DP-1"})
hl.workspace_rule({ workspace = 3, monitor = "DP-1"})
hl.workspace_rule({ workspace = 4, monitor = "DP-1"})
hl.workspace_rule({ workspace = 5, monitor = "DP-1"})
hl.workspace_rule({ workspace = 6, monitor = "DP-1"})
hl.workspace_rule({ workspace = 7, monitor = "DP-1"})
hl.workspace_rule({ workspace = 8, monitor = "DP-1"})
hl.workspace_rule({ workspace = 9, monitor = "DP-1"})
hl.config({

  scrolling = {
    fullscreen_on_one_column = true,
  },

  misc = {
    middle_click_paste = 0,
  },
  
  input = {
    kb_layout = "us, ru",
    kb_variant = "",
    kb_model = "",
    kb_options = "grp:alt_shift_toggle",
    kb_rules = "",

    scroll_factor = 1.0,

    follow_mouse = 1,

    sensitivity = -0.6, -- -1.0 - 1.0, 0 means no modification.
    emulate_discrete_scroll = 2,
  },
})

