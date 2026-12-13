# NixOS integration for home-manager. Which home-manager modules a host loads
# is decided per host: `home-manager.users.<name>.imports = [ ... ]` with
# entries from `flake.modules.homeManager`.
{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.home-manager = {config, ...}: {
    imports = [inputs.home-manager.nixosModules.home-manager];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hm-backup";
      users.${username}.home = {
        inherit username;
        homeDirectory = "/home/${username}";
        stateVersion = config.system.stateVersion;
      };
    };
  };
}
