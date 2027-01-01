# Profiles: bundles of aspects that hosts import.
{config, ...}: {
  flake.modules.nixos = {
    # What every machine gets, headless or not.
    base = {
      imports = with config.flake.modules.nixos; [
        avahi
        nix-settings
        openssh
        pkgs-stable
        tailscale
        timezone
        user
      ];
    };

    # A machine that is used interactively with KDE Plasma and the usual apps.
    # Everything that differs between desktops lives in the host's own files.
    desktop = {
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

    # Shared by the two laptops (Acer and Thinkpad).
    laptop = {
      imports = with config.flake.modules.nixos; [
        allow-unsupported-system
        boot-systemd
        kate
        laptop-apps
        mtr
        wireless
      ];
    };

    # Command line environment: git, tmux and zsh (system side and user side).
    shell = {
      imports = with config.flake.modules.nixos; [
        git
        tmux
        zsh
      ];
    };
  };

  flake.modules.homeManager = {
    desktop = {
      imports = with config.flake.modules.homeManager; [
        alacritty
        helium
        shell
        zed
      ];
    };

    shell = {
      imports = with config.flake.modules.homeManager; [
        zoxide
        zsh
      ];
    };
  };
}
