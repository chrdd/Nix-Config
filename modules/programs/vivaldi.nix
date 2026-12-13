{
  flake.modules.nixos.vivaldi = {pkgs, ...}: {
    nixpkgs.config.vivaldi = {
      proprietaryCodecs = true;
      enableWideVine = true;
    };
    environment.systemPackages = [pkgs.vivaldi];
  };
}
