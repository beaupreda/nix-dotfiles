{ pkgs, ... }:
{
  home.packages = with pkgs; [
    antigravity-cli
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
