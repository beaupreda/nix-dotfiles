{ pkgs, ... }:
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.sane.enable = true;

  programs.gphoto2.enable = true;
  programs.system-config-printer.enable = true;

  environment.systemPackages = [ pkgs.gphoto2fs ];

  # List services that you want to enable:
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.ipp-usb.enable = true;
  services.fstrim.enable = true;
}
