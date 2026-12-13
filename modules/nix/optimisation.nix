{
  flake.modules.nixos.store-optimisation = {
    # Optimize Nix-Store During Rebuilds
    # NOTE: Optimizes during builds - results in slower builds
    nix.settings.auto-optimise-store = true;
  };
}
