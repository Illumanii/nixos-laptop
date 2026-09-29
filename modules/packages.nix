{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox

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
