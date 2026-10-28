{ ... }:

{
  # SDDM provides a graphical login screen for Hyprland.
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # Audio services used by the Wayland session.
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  security.rtkit.enable = true;
}
