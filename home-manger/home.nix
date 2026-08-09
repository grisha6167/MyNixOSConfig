{ config, pkgs, inputs, ... }:
{
  home.username = "iisusa";
  home.homeDirectory = "/home/iisusa";
  home.stateVersion = "26.11";

  home.sessionVariables = {
    EDITOR = "nvim";
    fih = "echo goyda";
  };

  home.packages = with pkgs; [
    kdePackages.kate
    fastfetch
    vim
    wofi
    noctalia-shell
    lazygit
    superfile
    inputs.zen-browser.packages."${system}".default
  ];

  imports = [
    inputs.lazyvim.homeManagerModules.default
   ./modules
  ];
  programs.home-manager.enable = true;
  programs.fish.enable = true;

}
