{ config, ... }:
{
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
        path "${config.xdg.dataHome}/mpd/mpd.fifo"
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
