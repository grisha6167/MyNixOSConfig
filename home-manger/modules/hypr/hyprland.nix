{ pkgs, inputs, ...}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
    configType = "lua";
    # plugins = [  ];
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
