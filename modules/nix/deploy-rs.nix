# The deploy-rs CLI. The deploy nodes themselves are generated in
# modules/flake/hosts.nix.
{inputs, ...}: {
  flake.modules.nixos.deploy-rs = {pkgs, ...}: {
    environment.systemPackages = [
      inputs.deploy-rs.packages.${pkgs.stdenv.hostPlatform.system}.deploy-rs
    ];
  };
}
