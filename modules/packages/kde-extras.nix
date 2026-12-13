# Extra KDE applications and KWin scripts.
{
  flake.modules.nixos.kde-extras = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      kdePackages.krohnkite
      kdePackages.kwalletmanager
    ];
  };
}
