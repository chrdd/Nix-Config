{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.adb = {pkgs, ...}: {
    # programs.adb.enable = true;
    # FIXME: this is a single group name containing a space, so it matches no
    # group (and `adbusers` no longer exists). Kept as-is to preserve behaviour;
    # probably meant ["kvm"].
    users.users.${username}.extraGroups = ["adbusers kvm"];
    services.udev.packages = [
      pkgs.android-tools
      # pkgs.android-udev-rules
    ];
    environment.systemPackages = with pkgs; [
      pkgs.android-tools
    ];
  };
}
