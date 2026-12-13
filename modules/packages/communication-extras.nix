# More chat and mail clients.
{
  flake.modules.nixos.communication-extras = {
    pkgs,
    pkgs-stable,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      element-desktop
      # pkgs-stable.discord
      protonmail-desktop
      signal-desktop
      tutanota-desktop
    ];
  };
}
