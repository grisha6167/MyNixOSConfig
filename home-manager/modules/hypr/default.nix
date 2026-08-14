{ pkgs, inputs, ...}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
    configType = "lua";
    extraConfig = ''
      ${builtins.readFile ./monitors.lua}
      ${builtins.readFile ./autostart.lua}
      ${builtins.readFile ./binds.lua}
      ${builtins.readFile ./lookAndFeel.lua}
      ${builtins.readFile ./misc.lua}
      ${builtins.readFile ./windowRules.lua}
      '';
  };
}

