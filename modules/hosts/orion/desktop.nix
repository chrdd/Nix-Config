# Orion: session, input and desktop plumbing.
{
  flake.modules.nixos.orion = {
    lib,
    pkgs,
    ...
  }: {
    services.displayManager.defaultSession = "plasma";

    security.polkit.enable = true;
    services.gvfs.enable = true; # Mount, trash, and other functionalities
    services.tumbler.enable = true; # Thumbnail support for images
    services.colord.enable = true;
    musicbrainz-docker.enable = true;

    # Enable touchpad support (enabled default in most desktopManager).
    services.libinput.enable = true;

    programs.ssh.askPassword = lib.mkForce "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";

    environment.sessionVariables = {
      # WLR_NO_HARDWARE_CURSORS = "1";
      NIXOS_OZONE_WL = "1";
      # LIBGL_DEBUG = "verbose";
      EGL_PLATFORM = "wayland";
    };
  };
}
