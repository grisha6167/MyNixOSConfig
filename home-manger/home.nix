{ config, pkgs, inputs, ... }:
{
  home.username = "iisusa";
  home.homeDirectory = "/home/iisusa";
  home.stateVersion = "26.11";

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    kdePackages.kate
    fastfetch
    vim
    wofi
    noctalia-shell
    lazygit
  ];

  imports = [
   inputs.lazyvim.homeManagerModules.default
   inputs.niri-flake.homeModules.niri
  ./modules
  ];

  programs.home-manager.enable = true;

}
