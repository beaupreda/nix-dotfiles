{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  # Add host-specific LUKS devices here if using disk encryption:
  # boot.initrd.luks.devices."luks-<uuid>".device = "/dev/disk/by-uuid/<uuid>";

  networking.hostName = "kurald-galain";
  host.hasBattery = false;

  # Set to the NixOS release version initially installed on this host.
  system.stateVersion = "26.05";
}
