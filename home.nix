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
    github-cli
    gnumake
    cmake
    ninja
    gdb
    tree
    lavat
    luau
    luau-lsp
    unzip    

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
    proton-vpn

    # Shell utilities
    wget
    fastfetch
    btop
    python314
    love
    rustc
    cargo
    cmatrix
    yazi
    lazygit
    pipes
    tty-clock
    glow
    meson

    # Hyprland ecosystem
    quickshell
    rofi
    hyprpaper
    hyprshot
    hyprlauncher
    cava
    brightnessctl
    waybar
    swaybg
    wl-clipboard
    pavucontrol

    # Applications
    obs-studio
    vesktop
    audacity
    zed-editor
    zed-discord-presence

    # Fonts
    nerd-fonts.jetbrains-mono
    nerd-fonts.iosevka
    nerd-fonts.googlesanscode

    # Games
    steam
    prismlauncher
    olympus
  ];

  # Fish shell
  programs.fish = {
    enable = true;

    shellAliases = {
      copy-nix = "sudo cp -r /home/imani/nixconfig/. /etc/nixos/";
      fetch = "/home/imani/fetch/fetch";
    };
  };

  fonts.fontconfig.enable = true;

  programs.home-manager.enable = true;
}
