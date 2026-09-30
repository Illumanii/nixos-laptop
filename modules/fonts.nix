{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    ibm-plex
    inter
    jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];
}
