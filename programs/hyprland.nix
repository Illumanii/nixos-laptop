{ inputs, pkgs, ... }:

{
  imports = [
    inputs.noctalia.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # Status bar for the Hyprland session.
  programs.waybar.enable = true;

  # Application launcher for Hyprland.
  environment.systemPackages = with pkgs; [
    rofi-wayland
  ];

  programs.noctalia.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
