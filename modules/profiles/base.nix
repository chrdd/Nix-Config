# What every machine gets, headless or not.
{config, ...}: {
  flake.modules.nixos.base = {
    imports = with config.flake.modules.nixos; [
      avahi
      nix-settings
      openssh
      pkgs-stable
      tailscale
      timezone
      user
    ];
  };
}
