{
  config,
  pkgs,
  inputs,
  ...
}:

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
    cockatrice
    discord
    euphonica
    steam
    fd
    ripgrep
    wl-clipboard
  ];

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };

  programs.bat = {
    enable = true;
    config = {
      style = "numbers,changes,header";
    };
  };
  programs.eza = {
    enable = true;
    enableFishIntegration = true;
    icons = "auto";
    git = true;
    extraOptions = [
      "--group-directories-first"
      "--header"
    ];
  };
  programs.fastfetch.enable = true;
  programs.firefox = {
    enable = true;
    profiles.default = {
      isDefault = true;
    };
  };
  stylix.targets.firefox.profileNames = [ "default" ];
  programs.fish.enable = true;
  programs.fzf.enable = true;
  programs.ghostty = {
    enable = true;
    settings = {
      font-size = 16;
      background-opacity = 0.95;
    };
  };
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
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = [
      pkgs.clang-tools
      pkgs.curl
      pkgs.gcc
      pkgs.gnutar
      pkgs.lua-language-server
      pkgs.nil
      pkgs.nixfmt
      pkgs.ruff
      pkgs.stylua
      pkgs.tree-sitter
      pkgs.ty
    ];
  };
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-dotfiles/nvim";

  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "dark";
      };
      bar.default = {
        capsule = true;
        end = [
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
        launcher = {
          categories = false;
          layout = "simple";
          show_app_origin_indicator = false;
        };
      };

      theme = {
        source = "custom";
        custom_palette = "stylix";
        shell_mode = "dark";
        wallpaper_scheme = "m3-content";
      };

      wallpaper = {
        directory = "${config.home.homeDirectory}/nix-dotfiles/wallpapers";
        last.path = "${config.home.homeDirectory}/nix-dotfiles/wallpapers/awakening.png";
        monitors.eDP-1.path = "${config.home.homeDirectory}/nix-dotfiles/wallpapers/awakening.png";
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
          custom_image = "${config.home.homeDirectory}/nix-dotfiles/images/nixos.svg";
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
  programs.starship.enable = true;
  programs.tmux.enable = true;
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
        "Mod+Z" = "output-toggle eDP-1";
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
  programs.zoxide.enable = true;
  services.mpd = {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/Music";
    network = {
      listenAddress = "127.0.0.1";
      port = 6600;
    };
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "Pipewire Output"
      }
      audio_output {
        type "fifo"
        name "Visualizer"
        path "~/.local/share/mpd/mpd.fifo"
        format "44100:16:2"
      }
      sticker_file "${config.xdg.dataHome}/mpd/sticker.sql"
      auto_update "yes"
    '';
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
