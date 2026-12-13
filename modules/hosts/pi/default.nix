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

      # Available but not enabled on this host:
      #   searxng
    ];

    nixpkgs.hostPlatform = "aarch64-linux";
    system.stateVersion = "26.05";
    networking.hostName = "Pi";

    users.users.${owner.username}.openssh.authorizedKeys.keys = [owner.sshPublicKey];
    security.sudo.wheelNeedsPassword = false;

    services.tailscale.openFirewall = true;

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
