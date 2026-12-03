{ config, lib, ... }:
{
  options.host.gaming = lib.mkEnableOption "Steam and gaming support.";

  config = lib.mkIf config.host.gaming {
    programs.steam.enable = true;
    hardware.graphics.enable32Bit = true;
    services.pipewire.alsa.support32Bit = true;
  };
}
