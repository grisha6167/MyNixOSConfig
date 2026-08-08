{
  wayland.windowManager.hyprland = {
    enable = false;
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
