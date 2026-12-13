{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos.autologin = {
    services.displayManager = {
      autoLogin.enable = true;
      autoLogin.user = username;
    };
  };
}
