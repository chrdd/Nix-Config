# A machine that is used interactively with KDE Plasma and the usual apps.
# Everything that differs between desktops lives in the host's own files.
{config, ...}: {
  flake.modules.nixos.desktop = {
    imports = with config.flake.modules.nixos; [
      # session and hardware basics
      audio
      audio-clean
      avahi-user-services
      bluetooth
      # bluetooth-hq-audio
      desktop-user
      fonts
      kernel-latest
      kdeconnect
      locale
      plasma
      printing

      # networking
      firewall
      nas
      networkmanager

      # nix and system upkeep
      autoupgrade
      deploy-rs
      nh
      store-optimisation
      unfree

      # services
      docker
      flatpak
      gnupg
      sunshine
      syncthing
      thunar

      # apps
      alacritty
      communication-apps
      ghostty
      helium
      media-apps
      prismlauncher
      productivity-apps
      system-tools
      vivaldi
      vscodium
      winapps
      zed
      zen-browser
    ];
  };

  flake.modules.homeManager.desktop = {
    imports = with config.flake.modules.homeManager; [
      alacritty
      helium
      shell
      zed
    ];
  };
}
