{ pkgs, ... }:
{
  home.packages = with pkgs; [
    antigravity-cli
    bitwarden-desktop
    cockatrice
    discord
    euphonica
    lazygit
    fd
    ripgrep
    wl-clipboard
  ];
}
