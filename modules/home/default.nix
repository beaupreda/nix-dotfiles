{ osConfig, ... }:
{
  imports = [
    ./desktop
    ./development
    ./packages
    ./services
    ./shell
  ];

  xdg.userDirs.enable = true;

  home.stateVersion = osConfig.system.stateVersion;
}
