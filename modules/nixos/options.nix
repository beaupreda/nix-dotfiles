{ lib, ... }:
{
  options.host = {
    hasBattery = lib.mkEnableOption "Battery and laptop power management.";
    gaming = lib.mkEnableOption "Steam and gaming support.";
  };
}
