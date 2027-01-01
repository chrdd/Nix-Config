# Containers and virtual machines.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    docker = {pkgs, ...}: {
      virtualisation.docker.enable = true;
      users.users.${username}.extraGroups = ["docker"];
      environment.systemPackages = with pkgs; [docker-compose];
    };

    musicbrainz = {
      config,
      lib,
      ...
    }: {
      options.musicbrainz-docker.enable = lib.mkEnableOption "Docker for MusicBrainz";

      config = lib.mkIf config.musicbrainz-docker.enable {
        virtualisation.docker = {
          enable = true;
          daemon.settings.data-root = "/mnt/games/docker";
        };
        systemd.services.docker.unitConfig.RequiresMountsFor = "/mnt/games";
        users.users.octavian.extraGroups = ["docker"];
      };
    };

    virtualbox = {
      virtualisation.virtualbox.host.enable = true;
      virtualisation.virtualbox.host.enableExtensionPack = true;
      users.extraGroups.vboxusers.members = [username];

      # virtualisation.virtualbox.guest.enable = true;
      # virtualisation.virtualbox.guest.dragAndDrop = true;

      boot.kernelParams = ["kvm.enable_virt_at_load=0"];
    };

    # Vagrant on top of VirtualBox. Do not list `virtualbox` next to it.
    vagrant = {pkgs, ...}: {
      imports = [config.flake.modules.nixos.virtualbox];

      environment.systemPackages = with pkgs; [
        vagrant
      ];
    };

    waydroid = {
      virtualisation.waydroid.enable = true;
    };
  };
}
