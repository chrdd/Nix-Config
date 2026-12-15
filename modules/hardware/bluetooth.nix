{
  flake.modules.nixos.bluetooth = {
    config,
    lib,
    ...
  }: {
    hardware.enableRedistributableFirmware = true;

    boot.kernelModules = ["bluetooth" "btusb" "rfkill"];

    hardware.bluetooth = {
      enable = true;
      powerOnBoot = lib.mkDefault true; # ← only change needed
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
          FastConnectable = true;
          JustWorksRepairing = "always";
          Privacy = "device";
          Class = "0x000100";
          Experimental = true;
          KernelExperimental = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };

    services.blueman.enable = true;
    hardware.xpadneo.enable = true;

    boot = {
      extraModulePackages = with config.boot.kernelPackages; [xpadneo];
      extraModprobeConfig = ''
        options bluetooth disable_ertm=Y
        options btusb enable_autosuspend=0
      '';
      kernelParams = ["usbcore.autosuspend=-1"];
    };

    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="usb", DRIVERS=="btusb", ATTR{power/control}="on"
      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="8087", ATTR{power/control}="on"
      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="0a12", ATTR{power/control}="on"
      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="0cf3", ATTR{power/control}="on"
    '';
  };

  # Best-quality A2DP only: no low-latency codecs, LDAC at its highest bitrate.
  # LDAC "hq" needs a solid link; if it stutters, drop to "auto".
  flake.modules.nixos.bluetooth-hq-audio = {
    services.pipewire.wireplumber.extraConfig."51-bluez-hq-audio" = {
      "monitor.bluez.properties" = {
        "bluez5.enable-sbc-xq" = true;
        "bluez5.codecs" = ["ldac" "aptx_hd" "aptx" "aac" "sbc_xq" "sbc"];
        "bluez5.a2dp.ldac.quality" = "hq";
      };
    };
  };

  # Stay on the A2DP (stereo, full bandwidth) profile when an app opens the
  # microphone, instead of dropping to the mono, phone-quality headset profile.
  # Headset mics then need a manual profile switch.
  flake.modules.nixos.bluetooth-no-headset-switch = {
    services.pipewire.wireplumber.extraConfig."51-bluez-no-headset-switch" = {
      "wireplumber.settings"."bluetooth.autoswitch-to-headset-profile" = false;
    };
  };
}
