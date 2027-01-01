# Acer: Intel laptop running KDE Plasma.
{config, ...}: {
  configurations.nixos.Acer = {
    module = config.flake.modules.nixos.acer;
    deploy = {
      address = "100.92.67.16";
      interactiveSudo = true;
    };
  };

  flake.modules.nixos.acer = {pkgs, ...}: {
    imports = with config.flake.modules.nixos; [
      ./_hardware-configuration.nix

      # profiles
      base
      desktop
      laptop
      shell

      # hardware
      thermald

      # desktop session
      xserver

      # networking
      wireguard-dev

      # services and apps
      adb
      firefox
      guacamole
      insecure-electron-39
      steam

      # Available but not enabled on this host:
      #   razer  wazuh-agent  zabbix-agent
      #
      # home-manager has never been enabled on this host. To turn it on, add
      # `home-manager` above and set
      # `home-manager.users.<name>.imports = [ desktop ]` from
      # `config.flake.modules.homeManager`.
    ];

    networking.hostName = "Acer";
    system.stateVersion = "25.05";

    nix.settings.require-sigs = false;

    environment.systemPackages = with pkgs; [
      anydesk
      bitwarden-desktop
      freecad
      heroic
    ];
  };
}
