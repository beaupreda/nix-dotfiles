{ pkgs, ... }:
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  hardware.graphics = {
    enable = true;
  };
  hardware.sane.enable = true;

  programs.gphoto2.enable = true;
  programs.system-config-printer.enable = true;

  environment.systemPackages = [ pkgs.gphoto2fs ];

  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
  services.ipp-usb.enable = true;
  services.fwupd.enable = true;
}
