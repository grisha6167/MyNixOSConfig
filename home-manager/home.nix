{ config, pkgs, inputs, ... }:
{
  home.username = "iisusa";
  home.homeDirectory = "/home/iisusa";
  home.stateVersion = "26.11";
  nixpkgs.config.allowUnfree = true;

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    kdePackages.kate
    fastfetch
    hyprpaper
    wofi
    lazygit
    inputs.zen-browser.packages."${system}".default
    inputs.superfile.packages.${system}.default
    inputs.noctalia.packages.${system}.default
    vesktop
    lutris
    btop
    hyprshot
    qbittorrent
    gparted
  ];

  imports = [
    inputs.lazyvim.homeManagerModules.default
    inputs.noctalia.homeModules.default
   ./modules
  ];
  programs.home-manager.enable = true;

}
