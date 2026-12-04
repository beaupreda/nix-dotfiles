{ ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  # Add host-specific LUKS devices here if using disk encryption:
  # boot.initrd.luks.devices."luks-<uuid>".device = "/dev/disk/by-uuid/<uuid>";
  host.hasBattery = true;
  host.gaming = false;

  # Set to the NixOS release version initially installed on this host.
  system.stateVersion = "26.05";
}
