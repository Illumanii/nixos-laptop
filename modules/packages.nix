{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    git
    gnumake
    htop
    unzip
    zip
  ];
}
