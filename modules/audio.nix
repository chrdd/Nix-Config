# Audio and Bluetooth (PipeWire, BlueZ).
{
  flake.modules.nixos = {
    audio = {pkgs, ...}: {
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        # jack.enable = true;
      };
      environment.systemPackages = [pkgs.pipewire.jack];
    };

    # Keep the signal path as untouched as PipeWire allows:
    #  - the graph follows the stream's native rate instead of resampling it
    #    (44.1 kHz music stays 44.1 kHz, 96 kHz stays 96 kHz, ...)
    #  - when resampling is unavoidable (mixed rates), use the best quality
    #    setting (0-14, the default is 4)
    audio-clean = {
      services.pipewire.extraConfig = {
        pipewire."10-clean-clock"."context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.allowed-rates" = [44100 48000 88200 96000 176400 192000];
        };
        pipewire-pulse."10-clean-resample"."stream.properties"."resample.quality" = 14;
        client."10-clean-resample"."stream.properties"."resample.quality" = 14;
      };
    };

    # Keep audio nodes awake so there is no pop/delay when sound resumes.
    audio-no-suspend = {
      services.pipewire.wireplumber.extraConfig."99-disable-suspend" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              {"node.name" = "~alsa_input.*";}
              {"node.name" = "~alsa_output.*";}
            ];
            actions.update-props = {
              "session.suspend-timeout-seconds" = 0;
            };
          }
        ];
      };
    };

    bluetooth = {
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
    bluetooth-hq-audio = {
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
    bluetooth-no-headset-switch = {
      services.pipewire.wireplumber.extraConfig."51-bluez-no-headset-switch" = {
        "wireplumber.settings"."bluetooth.autoswitch-to-headset-profile" = false;
      };
    };
  };
}
