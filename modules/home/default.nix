{ osConfig, ... }:
{
  imports = [
    ./desktop
    ./development
    ./shell
    ./packages.nix
    ./services.nix
  ];

  xdg.userDirs.enable = true;

  home.stateVersion = osConfig.system.stateVersion;
}
