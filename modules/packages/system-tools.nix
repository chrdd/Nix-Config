# Small tools every desktop wants around.
{
  flake.modules.nixos.system-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      fastfetch
      gh
      git-crypt
      gparted
      lsd
      nix-output-monitor
      openssl
      scrcpy
      smartmontools
      steam-run
      unrar
      wget
      zoxide
    ];
  };
}
