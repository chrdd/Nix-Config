# Thinkpad: Intel (Arc/Xe) laptop running KDE Plasma on Wayland.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  configurations.nixos.Thinkpad = {
    module = config.flake.modules.nixos.thinkpad;
    deploy = {
      address = "100.64.111.21";
      interactiveSudo = true;
    };
  };

  flake.modules.nixos.thinkpad = {
    imports = with config.flake.modules.nixos; [
      ./_hardware-configuration.nix

      # profiles
      base
      cli-tools
      desktop
      home-manager
      laptop
      shell

      # hardware
      auto-cpufreq
      binfmt-aarch64
      fingerprint
      # fingerprint-goodix-550a # add the driver matching `lsusb`, see hardware/fingerprint.nix
      fwupd
      intel-cpu
      intel-gpu

      # desktop session
      sddm-wayland

      # networking
      avahi-mdns
      firewall-port-8000
      wireguard-dev

      # services and apps
      adb
      insecure-electron
      nix-ld
      rdp
      teamviewer

      # Available but not enabled on this host:
      #   razer  vagrant  virtualbox  wazuh-agent  zabbix-agent
    ];

    networking.hostName = "Thinkpad";
    system.stateVersion = "25.05";

    users.users.${username}.extraGroups = ["samba"];

    home-manager.users.${username}.imports = with config.flake.modules.homeManager; [
      desktop
    ];
  };
}
