{
  programs.noctalia = {
    enable = true;
    settings = {
      audio = {
        enable_overdrive = true;
      };
      bar.default = {
        auto_hide = true;
        background_opacity = 0.74999998323619366;
        capsule = true;
        capsule_opacity = 0.0;
        capsule_padding = 3.0;
        capsule_radius = 5;
        center = [ "workspaces" "active_window" ];
        concave_edge_corners = false;
        end = [ "group:g1" "keyboard_layout" "clock" "notifications" ];
        margin_ends = 0;
        radius = 10;
        radius_top_left = 0;
        radius_top_right = 0;
        reserve_space = false;
        scale = 1.300000011920929;
        show_on_workspace_switch = false;
        start = [ "control-center" "session" "sysmon" "wallpaper" ];
        thickness = 35;
        widget_spacing = 4;

        capsule_group = {
          accordion = false;
          accordion_direction = "end";
          enabled = true;
          fill = "surface_variant";
          id = "g1";
          members = [ "volume" "input_volume" ];
          opacity = 0.0;
          padding = 3.0;
          radius = 5.0;
        };
      };
      control_center = {
        hidden_tabs = [ "monitor" "power" "network" "bluetooth" "weather" ];
        shortcuts = [
          { type = "caffeine"; }
          { type = "notification"; }
          { type = "weather"; }
          { type = "session"; }
        ];
      };
      desktop_widgets = {
        schema_version = 2;
        widget_order = [ "desktop-widget-0000000000000001" "desktop-widget-0000000000000002" "desktop-widget-0000000000000003" ];
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        widget = {
          desktop-widget-0000000000000001 = {
            box_height = 128.0;
            box_width = 208.0;
            cx = 1800.0;
            cy = 836.0;
            output = "DP-1";
            rotation = 0.0;
            type = "volume";
            settings = {
              fill_color = "primary";
              track_color = "primary";
            };
          };
          desktop-widget-0000000000000002 = {
            box_height = 128.0;
            box_width = 208.0;
            cx = 1800.0;
            cy = 988.0;
            output = "DP-1";
            rotation = 0.0;
            type = "volume";
            settings = {
              device = "input";
            };
          };
          desktop-widget-0000000000000003 = {
            box_height = 0.0;
            box_width = 0.0;
            cx = 1810.0;
            cy = 108.5;
            output = "DP-1";
            rotation = 0.0;
            type = "clock";
            settings = {
              clock_style = "digital";
              format = "{:%I:%M}";
            };
          };
        };
      };
      dock = {
        auto_hide = true;
        enabled = true;
        magnification_scale = 1.1000000014901161;
        reserve_space = false;
      };
      idle = {
        behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 420.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 1800.0;
          };
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 500.0;
          };
        };
      };
      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [ "lockscreen-login-box@DP-1" "lockscreen-login-box@HDMI-A-1" ];
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        widget = {
          "lockscreen-login-box@DP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 960.0;
            cy = 898.0;
            output = "DP-1";
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          };
          "lockscreen-login-box@HDMI-A-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 640.0;
            cy = 538.0;
            output = "HDMI-A-1";
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          };
        };
      };
      notification = { monitors = [ "DP-1" ]; };
      osd = {
        monitors = [ "DP-1" ];
        kinds = {
          keyboard_layout = false;
          lock_keys = false;
        };
      };
      shell = {
        avatar_path = ~/nix/home-manger/modules/noctalia/media/goyda.jpg;
        corner_radius_scale = 0.55000000819563866;
        lang = "ru";
        password_style = "random";
        polkit_agent = true;
        show_location = false;
        time_format = "{:%I:%M}";
        launcher = {
          auto_paste = "off";
          compact = true;
          fetch_exchange_rates = false;
        };
        panel = {
          control_center_placement = "floating";
          open_near_click_control_center = true;
          transparency_mode = "soft";
        };
        screenshot = {
          directory = ~/images/Screenshots;
        };
      };
      theme = {
        builtin = "Catppuccin";
        community_palette = "";
        mode = "dark";
        wallpaper_scheme = "m3-content";
        templates = {
          builtin_ids = [ "btop" "cava" "kcolorscheme" ];
        };
      };
      wallpaper = {
        directory = ~/nix/home-manager/modules/noctalia/media;
        directory_dark = ~/nix/home-manager/modules/noctalia/media;
        directory_light = ~/nix/home-manager/modules/noctalia/media;
        fill_mode = "stretch";
        per_monitor_directories = true;
        transition = [ "fade" ];
        transition_duration = 500;
        default.path = ~/nix/home-manager/modules/noctalia/media/DP-1/0.png;
        monitor = {
          DP-1 = {
            directory = ~/nix/home-manager/modules/noctalia/media/DP-1;
            directory_dark = ~/nix/home-manager/modules/noctalia/media/DP-1;
            directory_light = ~/nix/home-manager/modules/noctalia/media/DP-1;
          };
          HDMI-A-1 = {
            directory = ~/nix/home-manager/modules/noctalia/media/HDMI-A-1;
            directory_dark = ~/nix/home-manager/modules/noctalia/media/HDMI-A-1;
            directory_light = ~/nix/home-manager/modules/noctalia/media/HDMI-A-1;
          };
        };
        monitors = {
          DP-1.path = ~/nix/home-manager/modules/noctalia/media/DP-1/0.png;
          HDMI-A-1.path = ~/nix/home-manager/modules/noctalia/media/HDMI-A-1/grid.jpg;
        };
      };
      weather = { enabled = false; };
      widget = {
        clock.format = "{:%I:%M}";
        control-center.custom_image = ~/nix/home-manager/modules/noctalia/media/nixos_logo_icon_.png;
        sysmon.stat = "cpu_temp";
      };
    };
  };
}
