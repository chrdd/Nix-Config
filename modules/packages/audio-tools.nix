# Mixers, equalizers and media-key helpers.
{
  flake.modules.nixos.audio-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      alsa-utils
      easyeffects
      jamesdsp
      pamixer
      pavucontrol
      playerctl
      wireplumber
    ];
  };
}
