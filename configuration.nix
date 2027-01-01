# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib,... }:

{
  imports =
    [
      ./modules/hardware-configuration.nix
      ./modules/fhs-run.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 7d";
  };

  nix.settings = {
    trusted-users = [
      "root"
      "iisusa"
    ];
    substituters = [
      "https://nix-cache.ru?priority=1"
      "https://mirrors.cernet.edu.cn/nix-channels/store?priority=2"
      # "https://nix-community.cachix.org?priority=3"
    ];
    extra-substituters = [ 
      "https://noctalia.cachix.org" 
      "https://nix-cache.ru/nix-community/" 
    ];
    extra-trusted-public-keys = [ 
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" 
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Novokuznetsk";

  # Select internationalisation properties.
  i18n.defaultLocale = "ru_RU.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.

  programs = {
    solaar.enable = true;
    hyprland.enable = true;
    hyprland.withUWSM = true;
    fish.enable = true;
    xwayland.enable = true;
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
      fontPackages = with pkgs; [ nerd-fonts.noto ];
    };
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override 
      {
        extraPkgs = pkgs: 
        [
          pkgs.libepoxy
          pkgs.zstd
        ]; 
      };
    };
  };

  hardware.logitech.wireless.enable = true;
  hardware.graphics.enable = true;

  services = {
    flatpak.enable = true;
    input-remapper.enable = true;
    power-profiles-daemon.enable = true;
    upower.enable = true;
    displayManager.ly.enable = true;
    displayManager.ly.settings = {
      animation = "colormix";
      inactivity_cmd = "systemctl poweroff";
      inactivity_delay = 300;
    };
    desktopManager.plasma6.enable = true;
    xserver = {
      videoDrivers = [ "amdgpu" ];
      enable = true;
      xkb = {
        layout = "us, ru";
        options = "grp:alt_shift_toggle";
      };
    };

    # Enable CUPS to print documents.
    printing.enable = true;
    printing.drivers = with pkgs; [ pantum-driver ];

    # Enable sound with pipewire.
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
  security.rtkit.enable = true;
  security.polkit = {
    enable = true;
    enablePkexecWrapper = true;
  };
  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."iisusa" = {
    isNormalUser = true;
    description = "iisusa";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [  ];
    shell = pkgs.fish;
  };


  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  fonts = {
    packages = with pkgs; [ nerd-fonts.noto corefonts ];
    fontconfig.defaultFonts.sansSerif = [ "NotoSans Nerd Font" ];
    fontconfig.defaultFonts.monospace = [ "NotoSansM Nerd Font" ];
  };


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.shells = with pkgs; [ fish bash zsh ];
  environment.systemPackages = with pkgs; [
    firefox
    toybox
    wget
    home-manager
    mesa-demos
    networkmanager
    ffmpeg
    git
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
