{
  flake.modules.nixos.musicbrainz = {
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
}
