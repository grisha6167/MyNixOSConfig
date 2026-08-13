{ pkgs, inputs, ...}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
