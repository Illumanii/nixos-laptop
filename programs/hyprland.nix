{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # Application launcher; the rice uses Rofi for its drun menu.
  environment.systemPackages = with pkgs; [
    rofi-wayland
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
