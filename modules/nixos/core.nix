{
  config,
  pkgs,
  username,
  ...
}:
{
  time.timeZone = "America/Toronto";

  i18n.defaultLocale = "en_CA.UTF-8";

  services.xserver.xkb = {
    layout = "us,ca";
    options = "grp:alt_shift_toggle";
  };
  console.useXkbConfig = true;

  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;

  nix.channel.enable = false;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.optimise.automatic = true;

  programs.nh = {
    enable = true;
    flake = "${config.users.users.${username}.home}/nix-dotfiles";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d";
    };
  };

  environment.systemPackages = with pkgs; [
    curl
    git
    vim
    wget
  ];

  security.polkit.enable = true;
}
