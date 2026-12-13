# Game stores, Wine and Proton helpers.
{
  flake.modules.nixos.gaming-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      gogdl
      itch
      protonup-qt
      wineWow64Packages.waylandFull
      winetricks
    ];
  };
}
