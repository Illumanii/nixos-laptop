
{ config, pkgs, serpantinum, ... }:

{
  imports = [
    serpantinum.homeManagerModules.default
  ];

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
    kdePackages.kdenlive
    krita
    vlc
    obsidian
    gimp

    # Shell utilities
    wget
    fastfetch
    btop
    python314
    love
    rustc
    cargo

    # Hyprland ecosystem
    quickshell
    rofi
    hyprpaper
    hyprshot
    hyprlauncher
    cava
    waybar
    swaybg
    wl-clipboard

    # Applications
    obs-studio
    vesktop
    audacity

    # Fonts
    nerd-fonts.jetbrains-mono

    # Games
    steam
    prismlauncher
    olympus
  ];

  # Serpantinum
  programs.serpantinum = {
    enable = true;
    systemd.enable = true;
  };

  # Fish shell
  programs.fish = {
    enable = true;

    shellAliases = {
      copy-nix = "sudo cp -r /home/imani/nixconfig/. /etc/nixos/";
    };
  };

  fonts.fontconfig.enable = true;

  programs.home-manager.enable = true;
}
