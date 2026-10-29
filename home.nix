{ config, inputs, pkgs, ... }:

{
  imports = [
    inputs.areofyl-fetch.homeManagerModules.default
  ];

  home.username = "imani";
  home.homeDirectory = "/home/imani";
  home.stateVersion = "26.05";

  # CozyShell: our own pastel Quickshell desktop shell.
  home.packages = with pkgs; [
    quickshell
  ];

  xdg.configFile."quickshell".source = ./dotfiles/quickshell;

  systemd.user.services.quickshell = {
    Unit = {
      Description = "CozyShell Quickshell desktop";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${pkgs.quickshell}/bin/qs -c ${config.xdg.configHome}/quickshell/shell.qml";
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
