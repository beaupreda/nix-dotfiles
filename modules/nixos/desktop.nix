{
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.noctalia-greeter.nixosModules.default
    inputs.umbriel.nixosModules.default
  ];

  programs.steam.enable = config.host.gaming;
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-archive-plugin
      thunar-volman
    ];
  };
  programs.umbriel.enable = true;

  environment.systemPackages = with pkgs; [
    file-roller
    gnome-calculator
    loupe
    papers
    simple-scan
    snapshot
  ];

  services.power-profiles-daemon.enable = true;
  services.upower.enable = config.host.hasBattery;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.tumbler.enable = true;

  programs.dconf.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor = {
        theme = config.stylix.cursor.name;
        size = config.stylix.cursor.size;
        path = "${config.stylix.cursor.package}/share/icons";
      };
      appearance = {
        hide_logo = true;
        scheme = "Synced";
        theme_mode = config.stylix.polarity;
        font_family = config.stylix.fonts.sansSerif.name;
        palette = with config.lib.stylix.colors.withHashtag; {
          primary = base0D;
          on_primary = base00;
          secondary = base0E;
          on_secondary = base00;
          tertiary = base0C;
          on_tertiary = base00;
          error = base08;
          on_error = base00;
          surface = base00;
          on_surface = base05;
          surface_variant = base01;
          on_surface_variant = base04;
          outline = base03;
          shadow = base00;
          hover = base02;
          on_hover = base05;
        };
        wallpaper = {
          path = "${config.stylix.image}";
          fill_mode = "crop";
          blur = 0.25;
        };
      };
    };
  };
}
