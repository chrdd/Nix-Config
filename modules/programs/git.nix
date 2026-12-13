{config, ...}: let
  inherit (config.flake.meta) owner;
in {
  flake.modules.nixos.git = {
    programs.git = {
      enable = true;
      config = {
        user.name = owner.name;
        user.email = owner.email;
        init.defaultBranch = "main";
        pull.rebase = true;
      };
    };
  };
}
