{ config, pkgs, ... }:

let
  fhs-run = pkgs.buildFHSEnv {
    name = "fhs-run";

    targetPkgs = pkgs: with pkgs; [
      # Базовые библиотеки
      glib
      zlib
      openssl

      # GTK
      gtk3
      gsettings-desktop-schemas
      shared-mime-info

      # X11
      libX11
      libXext
      libXrender
      libXi
      libXtst
      libXcursor
      libXrandr
      libxcb
      libxkbcommon

      # Графика
      mesa
      libGL

      # GTK-зависимости
      cairo
      pango
      atk
      gdk-pixbuf

      # Звук
      alsa-lib

      # Шрифты
      fontconfig
      freetype

      # Темы/иконки
      hicolor-icon-theme
      adwaita-icon-theme
    ];

    runScript = "fish";
  };
in
{
  environment.systemPackages = [
    fhs-run
  ];
}
