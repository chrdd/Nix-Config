{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.kate = {pkgs, ...}: {
    users.users.${username}.packages = [pkgs.kdePackages.kate];
  };
}
