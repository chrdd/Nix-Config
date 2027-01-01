# Small self-hosted services.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    syncthing = {pkgs, ...}: {
      environment.systemPackages = [pkgs.syncthing];

      services.syncthing = {
        enable = true;
        user = username;
        dataDir = "/home/${username}/Documents"; # Default folder for new synced folders
        configDir = "/home/${username}/Documents/.config/syncthing"; # Folder for Syncthing's settings and keys
      };
    };

    postgres = {
      services.postgresql = {
        enable = true;
        #package = pkgs.postgresql_15;
        # ...
      };
    };

    # Suwayomi manga server.
    manga = {
      services.suwayomi-server = {
        enable = true;

        dataDir = "/var/lib/suwayomi"; # Default is "/var/lib/suwayomi-server"
        openFirewall = true;

        settings = {
          server = {
            port = 4567;
            autoDownloadNewChapters = false;
            maxSourcesInParallel = 6;
            extensionRepos = [
              "https://raw.githubusercontent.com/suwayomi/tachiyomi-extension/repo/index.min.json"
            ];
          };
        };
      };
    };

    # Route a Mumble client's audio into a virtual microphone, plus a Murmur server.
    mumble-mic = {
      # Mic over mumble
      services.pipewire.extraConfig.pipewire."97-null-sink" = {
        "context.objects" = [
          {
            factory = "adapter";
            args = {
              "factory.name" = "support.null-audio-sink";
              "node.name" = "Null-Sink";
              "node.description" = "Null Sink";
              "media.class" = "Audio/Sink";
              "audio.position" = "FL,FR";
            };
          }
          {
            factory = "adapter";
            args = {
              "factory.name" = "support.null-audio-sink";
              "node.name" = "Null-Source";
              "node.description" = "Null Source";
              "media.class" = "Audio/Source";
              "audio.position" = "FL,FR";
            };
          }
        ];
      };
      services.pipewire.extraConfig.pipewire."98-virtual-mic" = {
        "context.modules" = [
          {
            name = "libpipewire-module-loopback";
            args = {
              "audio.position" = "FL,FR";
              "node.description" = "Mumble as Microphone";
              "capture.props" = {
                # Mumble's output node name.
                "node.target" = "Mumble";
                "node.passive" = true;
              };
              "playback.props" = {
                "node.name" = "Virtual-Mumble-Microphone";
                "media.class" = "Audio/Source";
              };
            };
          }
        ];
      };

      # Mumble server.
      services.murmur = {
        enable = true;
        bandwidth = 540000;
        bonjour = true;
        password = "password";
        autobanTime = 0;
        # autobanAttempts = 10;     # default: 10
        # autobanTimeframe = 120;   # default: 120
      };
    };

    teamviewer = {
      services.teamviewer.enable = true;
    };
  };
}
