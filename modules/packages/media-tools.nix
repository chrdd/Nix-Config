# Audio/video/image tools and players.
{
  flake.modules.nixos.media-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      ffmpegthumbnailer
      fluent-reader
      imagemagick
      kdePackages.kasts
      mpv
      picard
      viewnior
      yt-dlp
    ];
  };
}
