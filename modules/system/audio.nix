{
  flake.modules.nixos = {
    audio = {
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        jack.enable = true;
      };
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
  };
}
