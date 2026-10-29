{ pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # Keep a lightweight launcher available; CozyShell is the bar/shell.
  environment.systemPackages = with pkgs; [
    rofi-wayland
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
