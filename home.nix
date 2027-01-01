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
    system-config-printer
    satisfactorymodmanager
    sqlitebrowser
    kdePackages.kate
    kdePackages.kolourpaint
    mono
    fastfetch
    wofi
    lazygit
    inputs.zen-browser.packages.${system}.default
    vesktop
    lutris
    btop
    qbittorrent
    unityhub
    # vscode-fhs
    python3
    krita
    dotnet-sdk_10
    yt-dlp
    wl-clipboard
    vlc
    libreoffice
    headsetcontrol
    radmin-vpn-linux
    inputs.hiddify.packages.${system}.default
  ];

  imports = [
    inputs.lazyvim.homeManagerModules.default
    inputs.noctalia.homeModules.default
    inputs.nixvim.homeModules.nixvim
    ./home-manager
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/toml" = "nvim-2.desktop";
      "application/x-extension-htm" = "zen-beta.desktop";
      "application/x-extension-html" = "zen-beta.desktop";
      "application/x-extension-shtm" = "zen-beta.desktop";
      "application/x-extension-xht" = "zen-beta.desktop";
      "application/xhtml+xml" = "zen-beta.desktop";
      "application/pdf" = "zen-beta.desktop";
      "image/avif" = "org.kde.gwenview.desktop";
      "image/bmp" = "org.kde.gwenview.desktop";
      "image/heif" = "org.kde.gwenview.desktop";
      "image/jpeg" = "org.kde.gwenview.desktop";
      "image/png" = "org.kde.gwenview.desktop";
      "image/webp" = "org.kde.gwenview.desktop";
      "image/x-icns" = "org.kde.gwenview.desktop";
      "text/html" = "nvim-2.desktop";
      "text/x-csharp" = "code.desktop";
      "x-scheme-handler/chrome" = "zen-beta.desktop";
      "x-scheme-handler/discord" = "vesktop.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
    };
  };
  programs.home-manager.enable = true;
  programs.zoxide.enable = true;
  programs.zoxide.enableZshIntegration = true;
}
