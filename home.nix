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
    info = [
      "os"
      "kernel"
      "uptime"
    ];
  };
}
