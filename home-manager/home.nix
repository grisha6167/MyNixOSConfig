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
    kdePackages.kolourpaint
    fastfetch
    wofi
    lazygit
    inputs.zen-browser.packages.${system}.default
    vesktop
    lutris
    btop
    qbittorrent
    gparted
    unityhub
    vscode-fhs
    nsxiv
    python3
    krita
    dotnet-sdk
    yt-dlp
    ffmpeg
    vlc
    libreoffice
  ];

  imports = [
    inputs.lazyvim.homeManagerModules.default
    inputs.noctalia.homeModules.default
   ./modules
  ];
  programs.home-manager.enable = true;
}
