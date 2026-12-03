{ config, inputs, ... }:
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    settings = {
      bar.default = {
        capsule = true;
        end = [
          "tray"
          "notifications"
          "network"
          "bluetooth"
          "volume"
          "battery"
          "session"
        ];
        margin_edge = 8;
        margin_ends = 4;
        padding = 16;
        start = [
          "launcher"
          "workspaces"
          "group:g1"
        ];
        thickness = 48;
        opacity = 1.0;
        capsule_padding = 10.0;
        scale = 1.05;

        capsule_group = [
          {
            accordion = false;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "g1";
            members = [
              "media"
              "audio_visualizer"
            ];
          }
        ];
      };

      desktop_widgets = {
        enabled = false;
      };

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

      shell = {
        avatar_path = "${config.home.homeDirectory}/nix-dotfiles/resources/images/me.jpg";
        launcher = {
          categories = false;
          layout = "simple";
          show_app_origin_indicator = false;
        };
      };

      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = "stylix";
        shell_mode = "dark";
        wallpaper_scheme = "m3-content";
      };

      wallpaper = {
        directory = "${config.home.homeDirectory}/nix-dotfiles/resources/wallpapers";
        last.path = "${config.home.homeDirectory}/nix-dotfiles/resources/wallpapers/awakening.png";
        monitors.eDP-1.path = "${config.home.homeDirectory}/nix-dotfiles/resources/wallpapers/awakening.png";
      };

      widget = {
        audio_visualizer = {
          color_1 = "on_surface";
          color_2 = "primary_container";
        };

        clock = {
          scale = 1.05;
        };

        keyboard_layout = {
          show_glyph = false;
        };

        launcher = {
          capsule_padding = 0;
          capsule_radius = "auto";
          custom_image = "${config.home.homeDirectory}/nix-dotfiles/resources/images/nixos.svg";
          custom_image_colorize = true;
          font_scale = 1.4;
          glyph = "noctalia";
          scale = 2.0;
        };

        media = {
          artist_first = true;
          hide_album_art = true;
          hide_artist = false;
          hide_when_no_media = true;
          title_scroll = "on_hover";
          max_length = 192;
          min_length = 8;
        };

        network = {
          show_label = false;
        };

        battery = {
          show_label = false;
        };

        tray = {
          color = "on_surface";
          icon_color = "on_surface";
          colorize_icons = true;
        };

        volume = {
          mute_color = "surface_container_low";
          show_label = false;
        };

        workspaces = {
          active_pill_size = 1.0;
          color = "on_primary";
          empty_color = "on_error";
          focused_color = "on_surface";
          icon_color = "on_primary";
          labels_only_when_occupied = true;
          occupied_color = "outline_variant";
          show_labels = false;
        };
      };
    };
  };
}
