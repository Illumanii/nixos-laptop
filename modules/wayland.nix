{ pkgs, ... }:

{
  # Wayland bars, desktop shell, and application launchers.
  environment.systemPackages = with pkgs; [
    quickshell
    (waybar.overrideAttrs (oldAttrs: {
      mesonFlags = (oldAttrs.mesonFlags or [ ]) ++ [ "-Dexperimental=true" ];
    }))
    eww

    rofi
    wofi
    bemenu
    fuzzel
    tofi
    
    quickshell
  ];

  # Desktop portals for Wayland applications.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # PipeWire audio stack.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
}
