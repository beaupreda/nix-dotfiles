{
  lib,
  osConfig,
  pkgs,
  ...
}:
{
  home.packages =
    with pkgs;
    [
      bitwarden-desktop
      euphonica
      file-roller
      gnome-calculator
      loupe
      papers
      simple-scan
      snapshot
      wl-clipboard
    ]
    ++ lib.optionals osConfig.host.gaming [
      cockatrice
      discord
    ];
}
