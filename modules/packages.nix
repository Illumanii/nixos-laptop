{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fastfetch
    librewolf

    vscodium
    kitty
    vesktop
    obs-studio
    krita

    # Hyprland bar and application launcher
    waybar
    rofi-wayland

    # Media, productivity, and meetings
    vlc
    libreoffice-qt
    zoom-us

    # Proton apps available in nixpkgs
    proton-vpn
    protonmail-desktop
    protonmail-bridge-gui
    proton-pass
    proton-authenticator

    git
    gnumake
    htop
    unzip
    zip
  ];
}
