{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.razer = {
    hardware.openrazer.enable = true;
    users.users.${username}.extraGroups = ["openrazer"];
  };
}
