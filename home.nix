{ config, inputs, pkgs, ... }:

{
  imports = [
    inputs.areofyl-fetch.homeManagerModules.default
  ];

  home.username = "imani";
  home.homeDirectory = "/home/imani";
  home.stateVersion = "26.05";

  # Waybar and Rofi configs adapted from the Pinepuccin rice.
  xdg.configFile."waybar".source = ./dotfiles/waybar;
  xdg.configFile."rofi".source = ./dotfiles/rofi;

  systemd.user.services.waybar = {
    Unit = {
      Description = "Waybar status bar";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.waybar}/bin/waybar";
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  programs.fetch = {
    enable = true;
    info = [
      "os"
      "host"
      "kernel"
      "uptime"
      "packages"
      "shell"
      "display"
      "wm"
      "terminal"
      "cpu"
      "gpu"
      "memory"
      "disk"
      "battery"
    ];
  };
}
