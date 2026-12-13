{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    # The primary account, present on every host.
    user = {
      users.users.${username} = {
        isNormalUser = true;
        description = username;
        extraGroups = ["wheel"];
      };
    };

    # Extra groups for hosts that are used interactively at a desk.
    desktop-user = {
      users.users.${username}.extraGroups = [
        "networkmanager"
        "audio"
        "vboxusers"
        "dialout"
        "scanner"
        "lp"
      ];
    };
  };
}
