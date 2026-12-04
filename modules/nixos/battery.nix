{ config, lib, ... }:
{
  config = lib.mkIf config.host.hasBattery {
    services.upower.enable = true;
  };
}
