{
  config,
  inputs,
  lib,
  ...
}:
{
  options.host = {
    hasBattery = lib.mkEnableOption "battery and laptop power management";
    gaming = lib.mkEnableOption "steam and gaming support";

    username = lib.mkOption {
      type = lib.types.str;
      default = "beaupreda";
      description = "Name of main user account.";
    };

    avatar = lib.mkOption {
      type = lib.types.path;
      default = inputs.self + /resources/images/me.jpg;
      description = "User avatar.";
    };

    flakePath = lib.mkOption {
      type = lib.types.str;
      default = "${config.users.users.${config.host.username}.home}/nix-dotfiles";
      description = "Absolute path to the flake.";
    };
  };
}
