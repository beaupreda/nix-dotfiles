{ config, lib, ... }:
{
  config = lib.mkIf config.host.gaming {
    programs.steam.enable = true;
    hardware.graphics.enable32Bit = true;
    services.pipewire.alsa.support32Bit = true;
  };
}
