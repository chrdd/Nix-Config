{
  flake.modules.nixos.postgres = {
    services.postgresql = {
      enable = true;
      #package = pkgs.postgresql_15;
      # ...
    };
  };
}
