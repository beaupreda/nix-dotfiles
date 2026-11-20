{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.umbriel.homeModules.default
  ];

  home.username = "beaupreda";
  home.homeDirectory = "/home/beaupreda";

  programs.home-manager.enable = true;

  home.backupFileExtension = "backup";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    bitwarden-desktop
    fd
    ripgrep
    wl-clipboard
  ];

  programs.firefox = {
    enable = true;
    profiles.default = {
      isDefault = true;
    };
  };
  stylix.targets.firefox.profileNames = ["default"];
  programs.ghostty.enable = true;
  programs.git = {
    enable = true;
    settings = {
      user.name = "beaupreda";
      user.email = "beaupreda@proton.me";
      init.defaultBranch = "main";
      pull.rebase = false;
      push.autoSetupRemote = true;
      core.editor = "nvim";
    };
  };
  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "dark";
      };
    };
  };
  programs.umbriel = {
    enable = true;
    settings = {
      colors.border = with config.lib.stylix.colors.withHashtag; {
        focused = base0D;
        unfocused = base00;
        outer = base00;
      };
      general = {
        autostart = ["noctalia"];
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
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";
        "Mod+Q" = "window-close";
        "Mod+T" = "spawn ghostty";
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
      output."eDP-1".workspaces = 5;
    };
  };
  services.udiskie = {
    enable = true;
    automount = false;
    notify = true;
    tray = "never";
    settings = {
      device_added = 8;
      device_removed = 8;
      device_mounted = 8;
      device_unmounted = 8;
      job_failed = -1;
    };
  };
}
