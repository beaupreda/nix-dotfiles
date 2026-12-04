{ pkgs, ... }:
{
  home.packages = with pkgs; [
    bitwarden-desktop
    cockatrice
    discord
    euphonica
    file-roller
    gnome-calculator
    loupe
    papers
    simple-scan
    snapshot
    wl-clipboard
  ];
}
