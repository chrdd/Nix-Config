# Not used by any host at the moment (carried over from apps/obs.nix).
{
  flake.modules.nixos.obs = {pkgs, ...}: {
    programs.obs-studio = {
      #enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-vaapi
        obs-vkcapture
        obs-pipewire-audio-capture
      ];
    };
  };
}
