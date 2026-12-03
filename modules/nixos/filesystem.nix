{ lib, ... }:
{
  options.fileSystems = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule (
        { config, ... }:
        {
          config.options = lib.mkIf (config.fsType == "btrfs") [
            "compress=zstd"
            "noatime"
          ];
        }
      )
    );
  };
  options.boot.initrd.luks.devices = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule { config.allowDiscards = lib.mkDefault true; });
  };

  config = {
    services.fstrim.enable = true;
    services.btrfs.autoScrub.enable = true;
  };
}
