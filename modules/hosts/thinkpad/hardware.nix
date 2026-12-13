# Thinkpad: power, boot and laptop hardware tuning.
{
  flake.modules.nixos.thinkpad = {
    # Keep the last few generations only, the ESP is small.
    boot.loader.systemd-boot.configurationLimit = 3;

    # Intel P-State for hybrid core scheduling (essential for 240H)
    boot.kernelParams = [
      "intel_pstate=active"
      "elevator=none"
    ];

    # Better power management for hybrid Intel CPU (auto-cpufreq handles it)
    services.power-profiles-daemon.enable = false;

    # Bluetooth stays off until needed (overrides the aspect's default)
    hardware.bluetooth.powerOnBoot = false;

    # Backlight control
    hardware.acpilight.enable = true;

    # SSD health
    services.fstrim.enable = true;
  };
}
