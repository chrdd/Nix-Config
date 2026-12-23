# Players, streaming/recording and file-sharing apps.
{
  flake.modules.nixos.media-apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      ffmpeg
      localsend
      obs-studio
      plex-desktop
      plexamp
      qbittorrent-enhanced
      strawberry
      vlc
    ];
  };
}
