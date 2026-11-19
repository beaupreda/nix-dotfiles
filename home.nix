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

  programs.firefox.enable = true;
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
      general = {
        autostart = ["noctalia"];
      };
      layout = {
        mode = "dwindle";
      };
      keybinds = {
        "Mod+Escape" = "session-quit";
        "Mod+Q" = "window-close";
        "Mod+T" = "spawn ghostty";
      };
    };
  };
}
