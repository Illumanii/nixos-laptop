{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    fastfetch
    fetch
    zen-browser

    vscodium
    kitty
    vesktop
    obs-studio
    krita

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
