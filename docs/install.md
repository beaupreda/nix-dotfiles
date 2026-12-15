*There's probably a better way (more Nix way) to do this, but that's what I've got so far*

# Steps
1. Install base NixOS from USB with no desktop environment.
2. Clone this repository.
3. Copy `hardware-configuration.nix` to the appropriate host.
4. Configure host specific parameters in `default.nix` and `home.nix`.
5. `sudo nixos-rebuild switch --flake .#<hostname>` (and go get some tea, it takes a while!)
6. Create SSH key.
