{ config, ... }:
let
  mpdDataDir = config.services.mpd.dataDir;
in
{
  services.mpd = {
    enable = true;
    musicDirectory = config.xdg.userDirs.music;
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "Pipewire Output"
      }
      audio_output {
        type "fifo"
        name "Visualizer"
        path "${mpdDataDir}/mpd.fifo"
        format "44100:16:2"
      }
      sticker_file "${mpdDataDir}/sticker.sql"
      auto_update "yes"
    '';
  };

  services.udiskie = {
    enable = true;
    automount = false;
    notify = true;
    tray = "never";
    settings.notifications = {
      device_added = 8;
      device_removed = 8;
      device_mounted = 8;
      device_unmounted = 8;
      job_failed = -1;
    };
  };
}
