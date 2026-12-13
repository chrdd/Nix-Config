# `nix fmt` runs alejandra, the same formatter the editor uses.
{inputs, ...}: {
  perSystem = {system, ...}: {
    formatter = inputs.nixpkgs.legacyPackages.${system}.alejandra;
  };
}
