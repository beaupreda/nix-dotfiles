{
  config,
  lib,
  username,
  ...
}:
{
  options.host.avatar = lib.mkOption {
    type = lib.types.path;
    default = ../../resources/images/me.jpg;
    description = "User avatar.";
  };

  config = {
    users.users.${username} = {
      isNormalUser = true;
      description = "David-Alexandre Beaupre";
      extraGroups = [
        "camera"
        "lp"
        "networkmanager"
        "scanner"
        "video"
        "wheel"
      ];
    };

    services.accounts-daemon.enable = true;
    systemd.tmpfiles.rules = [
      "d /var/lib/AccountsService 0775 root root -"
      "d /var/lib/AccountsService/users 0700 root root -"
      "f+ /var/lib/AccountsService/users/${username} 0600 root root - [User]\\nIcon=${config.host.avatar}\\n"
    ];
  };
}
