{ inputs, pkgs, ... }:
let
  font = {
    package = pkgs.nerd-fonts.jetbrains-mono;
    name = "JetBrainsMono Nerd Font";
  };
in
{
  imports = [
    inputs.stylix.nixosModules.default
  ];

  stylix.enable = true;
  stylix.polarity = "dark";
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/kanagawa-dragon.yaml";
  stylix.cursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Original-Classic";
    size = 24;
  };
  stylix.fonts = {
    serif = font;
    sansSerif = font;
    monospace = font;
  };
  stylix.icons = {
    enable = true;
    package = pkgs.papirus-icon-theme;
    dark = "Papirus-Dark";
    light = "Papirus-Light";
  };
  stylix.image = inputs.self + "/resources/wallpapers/awakening.png";
}
