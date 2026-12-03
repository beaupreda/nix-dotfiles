{ config, lib, ... }:
{
  options.host.hasBattery = lib.mkEnableOption "Battery and laptop power management.";
  config = lib.mkIf config.host.hasBattery {
    services.upower.enable = true;
  };
}
