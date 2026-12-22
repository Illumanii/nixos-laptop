{ config, pkgs, ... }:

{
  home.username = "imani";
  home.homeDirectory = "/home/imani";

  # Keep this aligned with the initial Home Manager installation.
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    # Development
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
    kdePackages.kate

    # Shell utilities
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

    # Fonts
    nerd-fonts.jetbrains-mono
  ];

  programs.fish = {
    enable = true;

    shellAliases = {
      copy-nix = "sudo cp -r /home/imani/nixconfig/. /etc/nixos/";
    };
  };
  fonts.fontconfig.enable = true;
  programs.flatpak.enable = true;

  programs.home-manager.enable = true;
}
