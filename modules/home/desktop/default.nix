{ ... }:
{
  imports = [
    ./mime.nix
    ./noctalia.nix
    ./umbriel.nix
  ];

  programs.firefox = {
    enable = true;
    profiles.default = {
      isDefault = true;
    };
  };
  stylix.targets.firefox.profileNames = [ "default" ];

  programs.ghostty = {
    enable = true;
    settings = {
      font-size = 16;
      background-opacity = 0.95;
    };
  };
}
