{ config, ... }:
{
  programs.umbriel.settings = {
    keybinds = {
      "Mod+M" = "output-toggle eDP-1";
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

  programs.noctalia.settings = {
    lockscreen_widgets = {
      enabled = false;
      schema_version = 2;
      widget_order = [ "lockscreen-login-box@eDP-1" ];

      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };

      widget."lockscreen-login-box@eDP-1" = {
        box_height = 196.0;
        box_width = 810.0;
        cx = 768.0;
        cy = 682.0;
        output = "eDP-1";
        placement_height = 864.0;
        placement_width = 1536.0;
        rotation = 0.0;
        type = "login_box";

        settings = {
          background_color = "surface_container";
          background_opacity = 0.88;
          background_radius = 12.0;
          center_password_text = false;
          input_opacity = 1.0;
          input_radius = 6.0;
          layout = "regular";
          show_caps_lock = true;
          show_keyboard_layout = true;
          show_login_button = true;
          show_media = true;
          show_password_reveal = true;
          show_session_buttons = true;
          show_unlock_hint = true;
          show_weather = true;
        };
      };
    };

    wallpaper.monitors.eDP-1.path = "${config.home.homeDirectory}/nix-dotfiles/resources/wallpapers/awakening.png";
  };
}
