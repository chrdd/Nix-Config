# Inspecting and formatting Nix.
{
  flake.modules.nixos.nix-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      alejandra
      nix-diff
      nix-tree
      nvd
    ];
  };
}
