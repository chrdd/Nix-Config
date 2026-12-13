{
  flake.modules.nixos = {
    redistributable-firmware = {
      hardware.enableRedistributableFirmware = true;
    };

    # LVFS firmware updates (motherboard, peripherals)
    fwupd = {
      services.fwupd.enable = true;
    };
  };
}
