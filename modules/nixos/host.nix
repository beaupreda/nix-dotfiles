{
  config,
  lib,
  username,
  ...
}:
{
  options.host = {
    hasBattery = lib.mkEnableOption "battery and laptop power management";
    gaming = lib.mkEnableOption "steam and gaming support";

    avatar = lib.mkOption {
      type = lib.types.path;
      default = ../../resources/images/me.jpg;
      description = "User avatar.";
    };

    flakePath = lib.mkOption {
      type = lib.types.str;
      default = "${config.users.users.${username}.home}/nix-dotfiles";
      description = "Absolute path to the flake.";
    };
  };
}
