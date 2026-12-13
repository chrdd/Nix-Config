{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    virtualbox = {
      virtualisation.virtualbox.host.enable = true;
      virtualisation.virtualbox.host.enableExtensionPack = true;
      users.extraGroups.vboxusers.members = [username];

      # virtualisation.virtualbox.guest.enable = true;
      # virtualisation.virtualbox.guest.dragAndDrop = true;

      boot.kernelParams = ["kvm.enable_virt_at_load=0"];
    };

    # Vagrant on top of VirtualBox. Do not list `virtualbox` next to it.
    vagrant = {pkgs, ...}: {
      imports = [config.flake.modules.nixos.virtualbox];

      environment.systemPackages = with pkgs; [
        vagrant
      ];
    };
  };
}
