{ ... }:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  boot.initrd.luks.devices."luks-fe2e0ad7-2a62-4060-af91-21f51cd3fbc3".device =
    "/dev/disk/by-uuid/fe2e0ad7-2a62-4060-af91-21f51cd3fbc3";

  host.hasBattery = true;
  host.gaming = false;

  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?
}
