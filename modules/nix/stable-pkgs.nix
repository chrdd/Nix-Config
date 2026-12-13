# Makes the `pkgs-stable` module argument (nixos-25.05) available to every
# other NixOS aspect.
{inputs, ...}: {
  flake.modules.nixos.pkgs-stable = {pkgs, ...}: {
    _module.args.pkgs-stable = import inputs.nixpkgs-stable {
      inherit (pkgs.stdenv.hostPlatform) system;
      config = {
        allowUnfree = true;
        allowUnsupportedSystem = true;
      };
    };
  };
}
