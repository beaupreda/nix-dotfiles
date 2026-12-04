{
  config,
  inputs,
  lib,
  osConfig,
  ...
}:
let
  workspaceKeybinds = lib.listToAttrs (
    lib.concatMap (
      n:
      let
        i = toString n;
      in
      [
        (lib.nameValuePair "Mod+${i}" "workspace-switch ${i}")
        (lib.nameValuePair "Mod+Shift+${i}" "window-move-to-workspace ${i}")
      ]
    ) (lib.range 1 9)
  );
in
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
        "Mod+O" = "overview-toggle";
        "Mod+P" = "spawn noctalia msg screenshot-fullscreen";
        "Mod+Q" = "window-close";
        "Mod+S" = "spawn noctalia msg panel-toggle control-center";
        "Mod+T" = "spawn ghostty";
        "Mod+Z" = "spawn noctalia msg panel-toggle session";
        "Mod+Shift+P" = "spawn noctalia msg screenshot-region";
      }
      // workspaceKeybinds;
      input.keyboard = {
        inherit (osConfig.services.xserver.xkb) layout options;
      };
    };
  };
}
