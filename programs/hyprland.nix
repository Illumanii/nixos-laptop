{ inputs, ... }:

{
  imports = [
    inputs.noctalia.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  programs.noctalia.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
