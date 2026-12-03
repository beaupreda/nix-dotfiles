{ config, ... }:
{
  programs.umbriel.settings = {
    keybinds = {
      "Mod+M" = "output-toggle eDP-1";
    };
    output."HDMI-A-1" = {
      mode = "2560x1440@144";
      position = [
        0
        0
      ];
      workspaces = 5;
      hdr = "auto";
    };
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
    wallpaper.monitors.HDMI-A-1.path = "${config.stylix.image}";
    wallpaper.monitors.eDP-1.path = "${config.stylix.image}";
  };
}
