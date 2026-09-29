{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    zen-browser

    vscodium
    kitty
    vesktop
    obs-studio
    krita

    git
    gnumake
    htop
    unzip
    zip
  ];
}
