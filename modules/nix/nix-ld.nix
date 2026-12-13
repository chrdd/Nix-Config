# Run unpatched Linux binaries. Hosts add their own `programs.nix-ld.libraries`.
{
  flake.modules.nixos.nix-ld = {
    programs.nix-ld.enable = true;
  };
}
