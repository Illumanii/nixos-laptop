
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Networking
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  # Localization
  time.timeZone = "America/New_York";

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  # Desktop environments
  services.xserver = {
    enable = true;

    xkb = {
      layout = "us";
      variant = "";
    };
  };

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Hardware and peripherals
  services.printing.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  # User account
  users.users.imani = {
    isNormalUser = true;
    description = "Imani";

    extraGroups = [
      "networkmanager"
      "wheel"
    ];

    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # Programs
  programs = {
    firefox.enable = true;
    fish.enable = true;
  };

  # System packages
  environment.systemPackages = with pkgs; [
    # Development
    gcc
    clang
    clang-tools
    git
    gnumake
    cmake
    ninja
    gdb

    # Editors and terminals
    vim
    neovim
    kitty
    vscodium

    # Shell utilities
    fish
    wget
    fastfetch
    btop
    python314

    # Hyprland ecosystem
    quickshell
    rofi
    hyprpaper
    hyprlauncher
    cava
    waybar

    # Applications
    obs-studio
    vesktop
  ];

  fonts.packages = with pkgs; [
     nerd-fonts.jetbrains-mono
  ];


  # Security and services
  nixpkgs.config.allowUnfree = true;

  services.openssh.enable = true;

  # System version
  system.stateVersion = "26.05";

  # Swap
  swapDevices = [{
  	device = "/swapfile";
 	size = 16 * 1024; # 16 GiB, in MiB
  }];
}
