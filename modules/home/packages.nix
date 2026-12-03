{ pkgs, ... }:
{
  home.packages = with pkgs; [
    antigravity-cli
    bitwarden-desktop
    cockatrice
    discord
    euphonica
    lazygit
    steam
    fd
    ripgrep
    wl-clipboard
  ];
}
