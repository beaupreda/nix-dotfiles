{ username, ... }:
let
  avatar = ../../resources/images/me.jpg;
in
{
  # Define a user account. Don't forget to set a password with ‘passwd’.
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
    "f+ /var/lib/AccountsService/users/${username} 0600 root root - [User]\\nIcon=${avatar}\\n"
  ];
}
