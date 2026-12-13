{
  flake.modules.nixos.acer = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      anydesk
      bitwarden-desktop
      freecad
      heroic
    ];
  };
}
