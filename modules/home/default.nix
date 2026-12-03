{ osConfig, ... }:
{
  imports = [
    ./desktop
    ./dev
    ./shell
    ./packages.nix
    ./services.nix
  ];

  xdg.userDirs.enable = true;

  home.stateVersion = osConfig.system.stateVersion;
}
