{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.initrd.luks.devices."luks-7c780d6f-5c2c-426a-9b13-73602430e298".device =
    "/dev/disk/by-uuid/7c780d6f-5c2c-426a-9b13-73602430e298";

  host.hasBattery = true;
  host.gaming = false;

  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?
}
