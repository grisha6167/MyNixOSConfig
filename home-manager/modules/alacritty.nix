{
  programs.alacritty = {
    enable = true;
    settings = {
      env = {
        "EDITOR" = "nvim";
        # "SHELL" = "fish";
      };
      keyboard = {
        bindings = [
          {
            key = "C";
            mods = "Control";
            action = "Copy";
          }
          {
            key = "V";
            mods = "Control";
            action = "Paste";
          }
        ];
      };
      colors = {
          bright = {
            black = "#585b70";
            blue = "#74a8fc";
            cyan = "#6bd7ca";
            green = "#89d88b";
            magenta = "#f2aede";
            red = "#f37799";
            white = "#bac2de";
            yellow = "#ebd391";
          };
          cursor = {
              cursor = "#f5e0dc";
              text = "#1e1e2e";
          };
          normal = {
              black = "#45475a";
              blue = "#89b4fa";
              cyan = "#94e2d5";
              green = "#a6e3a1";
              magenta = "#f5c2e7";
              red = "#f38ba8";
              white = "#a6adc8";
              yellow = "#f9e2af";
          };
          primary = {
            background = "#1e1e2e";
            foreground = "#cdd6f4";
          };
          selection = {
            background = "#585b70";
            text = "#cdd6f4";
          };
      };
    };
  };
}
