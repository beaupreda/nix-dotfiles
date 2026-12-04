{
  config,
  inputs,
  lib,
  osConfig,
  ...
}:
let
  inherit (osConfig.host) hasBattery;
in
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
        ]
        ++ lib.optionals hasBattery [ "battery" ]
        ++ [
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

      shell = {
        avatar_path = "${osConfig.host.avatar}";
        launcher = {
          categories = false;
          layout = "simple";
          show_app_origin_indicator = false;
        };
        polkit_agent = true;
      };

      theme = {
        mode = config.stylix.polarity;
        source = "custom";
        custom_palette = "stylix";
        shell_mode = config.stylix.polarity;
        wallpaper_scheme = "m3-content";
      };

      wallpaper = {
        directory = "${inputs.self + "/resources/wallpapers"}";
        last.path = "${config.stylix.image}";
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
          custom_image = "${inputs.self + "/resources/images/nixos.svg"}";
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

        battery = lib.mkIf hasBattery {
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
