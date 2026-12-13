# Plain `nix.gc` for hosts that do not use nh (nh.clean replaces it).
{
  flake.modules.nixos.nix-gc = {
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };
}
