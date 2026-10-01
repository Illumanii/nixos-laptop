{ inputs, ... }:

{
  imports = [
    inputs.areofyl-fetch.homeManagerModules.default
  ];

  home.username = "imani";
  home.homeDirectory = "/home/imani";
  home.stateVersion = "26.05";

  programs.fetch = {
    enable = true;
    labelColor = "red";
    info = [
      "os"
      "kernel"
      "uptime"
    ];
  };
}
