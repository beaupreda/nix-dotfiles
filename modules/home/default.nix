{ ... }:
{
  imports = [
    ./desktop
    ./dev
    ./shell
    ./packages.nix
    ./services.nix
  ];

  home.username = "beaupreda";
  home.homeDirectory = "/home/beaupreda";

  programs.home-manager.enable = true;

  home.backupFileExtension = "backup";
  home.stateVersion = "26.05";
}
