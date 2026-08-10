{ config, pkgs, inputs, ... }:
{
  home.username = "iisusa";
  home.homeDirectory = "/home/iisusa";
  home.stateVersion = "26.11";
  nixpkgs.config.allowUnfree = true;
  # home.pointerCursor = {
  #   enable = true;
  #   package = pkgs.capitaine-cursors;
  #   name = "capitaine-dark";
  # };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    kdePackages.kate
    fastfetch
    hyprpaper
    wofi
    noctalia-shell
    lazygit
    superfile
    inputs.zen-browser.packages."${system}".default
    vesktop
    lutris
    btop
  ];

  imports = [
    inputs.lazyvim.homeManagerModules.default
   ./modules
  ];
  programs.home-manager.enable = true;
}
