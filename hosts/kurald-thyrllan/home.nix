{ config, ... }:
{
  programs.umbriel.settings = {
    output."eDP-1" = {
      mode = "1920x1080@60";
      position = [
        2560
        0
      ];
      workspaces = 5;
    };
  };

  programs.noctalia.settings = {
    wallpaper.monitors.eDP-1.path = "${config.stylix.image}";
  };
}
