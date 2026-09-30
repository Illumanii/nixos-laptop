{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    neofetch
    fastfetch
    fetch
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
