# Applications that need little configuration.
{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    firefox = {
      programs.firefox.enable = true;
    };

    vivaldi = {pkgs, ...}: {
      nixpkgs.config.vivaldi = {
        proprietaryCodecs = true;
        enableWideVine = true;
      };
      environment.systemPackages = [pkgs.vivaldi];
    };

    zen-browser = {pkgs, ...}: {
      environment.systemPackages = [
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };

    helium = {pkgs, ...}: {
      environment.systemPackages = [
        inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };

    alacritty = {pkgs, ...}: {
      environment.systemPackages = [pkgs.alacritty];
    };

    ghostty = {pkgs, ...}: {
      environment.systemPackages = [pkgs.ghostty];
    };

    kate = {pkgs, ...}: {
      users.users.${username}.packages = [pkgs.kdePackages.kate];
    };

    # Not used by any host at the moment.
    obs = {pkgs, ...}: {
      programs.obs-studio = {
        #enable = true;
        plugins = with pkgs.obs-studio-plugins; [
          wlrobs
          obs-vaapi
          obs-vkcapture
          obs-pipewire-audio-capture
        ];
      };
    };

    # https://github.com/gmodena/nix-flatpak
    flatpak = {
      imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];

      services.flatpak = {
        enable = true;
        update.onActivation = true;
        packages = [
          "com.github.tchx84.Flatseal"
          "org.onlyoffice.desktopeditors"
          # "tv.plex.PlexDesktop"
          # "tv.plex.PlexHTPC"
          # "dev.vencord.Vesktop"
          # "io.github.zen_browser.zen"
        ];
      };
    };

    winapps = {pkgs, ...}: let
      inherit (pkgs.stdenv.hostPlatform) system;
    in {
      environment.systemPackages = [
        inputs.winapps.packages.${system}.winapps
        inputs.winapps.packages.${system}.winapps-launcher
      ];
    };

    gnupg = {
      programs.gnupg.agent = {
        enable = true;
        enableSSHSupport = true;
      };
    };

    mtr = {
      programs.mtr.enable = true;
    };

    adb = {pkgs, ...}: {
      # programs.adb.enable = true;
      # FIXME: this is a single group name containing a space, so it matches no
      # group (and `adbusers` no longer exists). Kept as-is to preserve behaviour;
      # probably meant ["kvm"].
      users.users.${username}.extraGroups = ["adbusers kvm"];
      services.udev.packages = [
        pkgs.android-tools
        # pkgs.android-udev-rules
      ];
      environment.systemPackages = with pkgs; [
        pkgs.android-tools
      ];
    };

    steam = {pkgs, ...}: {
      hardware.steam-hardware.enable = true;
      programs.steam = {
        enable = true;
        # package = pkgs.millennium-steam;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
        gamescopeSession.enable = true;
        extraCompatPackages = [
          # inputs.nix-proton-cachyos.packages.${system}.proton-cachyos
          pkgs.proton-ge-bin
        ];
        package = pkgs.steam.override {
          extraEnv = {
            GAMEMODERUN = "1";
          };
        };
      };
      programs.gamemode.enable = true;
    };

    prismlauncher = {
      pkgs,
      pkgs-stable,
      ...
    }: {
      environment.systemPackages = with pkgs; [
        (prismlauncher.override {
          additionalPrograms = [ffmpeg];

          jdks = [
            graalvmPackages.graalvm-ce
            pkgs-stable.jdk8
            zulu
            zulu17
            zulu21
          ];
        })
      ];
    };
  };

  flake.modules.homeManager = {
    helium = {
      config,
      lib,
      ...
    }: {
      options.helium.extensions = lib.mkOption {
        type = lib.types.attrsOf lib.types.str;
        default = {
          bitwarden = "nngceckbapebfimnlniiiahkandclblb";
          hover-zoom-plus = "pccckmaobkjjboncdfnnofkonhgpceea";
          new-tab-redirect = "icpgjfneehieebagbmdbhnlpiopdcmna";
          sponsorblock = "mnjggcdmjocbbbhaepdhchncahnbgone";
          linkwarden-manager = "pbgogjmcdjfgmobonplkijmikhahppgc";
        };
        description = "Chrome Web Store extensions to install, as name = id";
      };

      config.xdg.configFile = lib.mapAttrs' (_: id:
        lib.nameValuePair "net.imput.helium/External Extensions/${id}.json" {
          text = builtins.toJSON {
            external_update_url = "https://clients2.google.com/service/update2/crx";
          };
        })
      config.helium.extensions;
    };

    alacritty = {pkgs, ...}: {
      fonts.fontconfig.enable = true;
      home.packages = [pkgs.nerd-fonts.jetbrains-mono];

      programs.alacritty = {
        enable = true;
        settings.font = {
          normal = {
            family = "JetBrainsMono Nerd Font";
            style = "Regular";
          };
          size = 11.25; # Alacritty's default, so nothing changes size
        };
      };
    };
  };
}
