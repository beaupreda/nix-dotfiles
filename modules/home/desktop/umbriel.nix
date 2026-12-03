{ config, inputs, ... }:
{
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    enable = true;
    settings = {
      colors.border = with config.lib.stylix.colors.withHashtag; {
        focused = base0D;
        unfocused = base00;
        outer = base00;
      };
      environment = {
        "GTK_IM_MODULE" = "simple";
      };
      general = {
        autostart = [ "noctalia" ];
        mod_key = "Super";
        xwayland = true;
      };
      layout = {
        mode = "dwindle";
      };
      keybinds = {
        "Mod+Escape" = "session-quit";
        "Mod+D" = "spawn noctalia msg panel-toggle launcher";
        "Mod+E" = "spawn thunar";
        "Mod+F" = "spawn firefox";
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";
        "Mod+M" = "output-toggle eDP-1";
        "Mod+O" = "overview-toggle";
        "Mod+P" = "spawn noctalia msg screenshot-fullscreen";
        "Mod+Q" = "window-close";
        "Mod+S" = "spawn noctalia msg panel-toggle control-center";
        "Mod+T" = "spawn ghostty";
        "Mod+Z" = "spawn noctalia msg panel-toggle session";
        "Mod+Shift+P" = "spawn noctalia msg screenshot-region";
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";
      };
      input.keyboard = {
        layout = "us,ca";
        options = "grp:alt_shift_toggle";
      };
      output."HDMI-A-1".mode = "2560x1440@144";
      output."HDMI-A-1".position = [
        0
        0
      ];
      output."HDMI-A-1".workspaces = 5;
      output."HDMI-A-1".hdr = "auto";
      output."eDP-1".mode = "1920x1080@60";
      output."eDP-1".position = [
        2560
        0
      ];
      output."eDP-1".workspaces = 5;
    };
  };
}
