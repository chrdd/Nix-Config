# Pi: headless Raspberry Pi 4 (aarch64) built as an SD image and deployed
# over Tailscale.
{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta) owner;
in {
  configurations.nixos.Pi = {
    module = config.flake.modules.nixos.pi;
    deploy.address = "100.115.253.82";
  };

  flake.modules.nixos.pi = {pkgs, ...}: {
    imports = with config.flake.modules.nixos; [
      (inputs.nixpkgs + "/nixos/modules/installer/sd-card/sd-image-aarch64.nix")

      # profiles
      base
      home-manager
      shell

      # hardware
      redistributable-firmware
      zram

      # networking and services
      nix-gc
      openssh-hardened
      tailscale-router
      wol-sender
    ];

    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.05";
    networking.hostName = "Pi";

    users.users.${owner.username}.openssh.authorizedKeys.keys = [owner.sshPublicKey];
    security.sudo.wheelNeedsPassword = false;

    services.tailscale.openFirewall = true;
    tailscaleRouter = {
      enable = true;
      advertiseRoutes = ["192.168.3.0/24"]; # replace with your LAN
      exitNode = true;
    };

    wolSender = {
      enable = true;
      broadcast = "192.168.3.255";
      targets = {
        orion = "a8:a1:59:5d:fb:8e";
        truenas = "10:e7:c6:1e:05:2d"; # server's MAC
      };
    };

    environment.systemPackages = with pkgs; [
      git
      nano
      btop
      lsd
      tmux
    ];

    home-manager.users.${owner.username}.imports = with config.flake.modules.homeManager; [
      shell
    ];
  };
}
