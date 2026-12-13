{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.syncthing = {pkgs, ...}: {
    environment.systemPackages = [pkgs.syncthing];

    services.syncthing = {
      enable = true;
      user = username;
      dataDir = "/home/${username}/Documents"; # Default folder for new synced folders
      configDir = "/home/${username}/Documents/.config/syncthing"; # Folder for Syncthing's settings and keys
    };
  };
}
