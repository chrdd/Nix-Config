{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.docker = {pkgs, ...}: {
    virtualisation.docker.enable = true;
    users.users.${username}.extraGroups = ["docker"];
    environment.systemPackages = with pkgs; [docker-compose];
  };
}
