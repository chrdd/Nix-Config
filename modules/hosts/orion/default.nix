# Orion: AMD desktop (Ryzen 7 5800X3D, RX 9070 XT), KDE Plasma, gaming and
# local LLMs. This file picks the features; the details that only make sense
# on this machine are in hardware.nix, desktop.nix and packages.nix.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  configurations.nixos.Orion = {
    module = config.flake.modules.nixos.orion;
    deploy = {
      address = "100.117.185.63";
      interactiveSudo = true;
    };
  };

  flake.modules.nixos.orion = {
    imports = with config.flake.modules.nixos; [
      ./_hardware-configuration.nix

      # profiles
      base
      desktop
      home-manager
      shell
      musicbrainz

      # hardware
      amd-cpu
      amd-gpu
      audio-no-suspend
      binfmt-aarch64
      fwupd
      lact
      media-keys
      redistributable-firmware
      smartd
      suspend-then-hibernate
      virtual-camera
      zram

      # desktop session
      autologin
      sddm-astronaut
      sddm-wayland
      xserver

      # networking
      cast
      firewall-port-8000
      nfs
      wol-target

      # services and apps
      fonts-extra
      insecure-electron
      nix-ld
      ntfs
      ollama
      steam
      vm-tools
      waydroid
      zsh-extras

      # package groups
      audio-tools
      cli-tools
      communication-extras
      dev-tools
      display-tools
      gaming-tools
      graphics-libs
      hardware-tools
      kde-extras
      media-tools
      network-tools
      nix-tools
      remote-desktop-tools
      theming

      # Available but not enabled on this host:
      #   adb  guacamole  hip  hyprland  internet-sharing  packet-tracer
      #   rdp  wazuh-agent  zabbix-agent
    ];

    networking.hostName = "Orion";
    system.stateVersion = "23.11"; # Did you read the comment?

    home-manager.users.${username}.imports = with config.flake.modules.homeManager; [
      aider
      desktop
      plasma
    ];

    nix.settings = {
      max-jobs = "auto";
      trusted-users = [username];
    };

    services.tailscale.openFirewall = true; # UDP 41641, helps direct connections
    wolTarget = {
      enable = true;
      interface = "enp5s0"; # check yours
    };
  };
}
