{ lib, ... }:
{
  options.host = {
    hasBattery = lib.mkEnableOption "battery and laptop power management";
  };
}
