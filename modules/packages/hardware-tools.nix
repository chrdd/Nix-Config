# Flashing, disk testing and scanner tools.
{
  flake.modules.nixos.hardware-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      caligula
      f3
      pineflash
      rpi-imager
      sane-backends
    ];
  };
}
