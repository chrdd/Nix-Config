# Icon themes and theme switchers.
{
  flake.modules.nixos.theming = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      nwg-look
      papirus-icon-theme
    ];
  };
}
