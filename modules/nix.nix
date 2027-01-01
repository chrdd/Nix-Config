# Nix itself: settings, cleanup, nixpkgs policy, home-manager and tooling.
{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    nix-settings = {
      nix.settings = {
        experimental-features = ["nix-command" "flakes"];
        trusted-users = ["root" "@wheel"];
      };
    };

    store-optimisation = {
      # Optimize Nix-Store During Rebuilds
      # NOTE: Optimizes during builds - results in slower builds
      nix.settings.auto-optimise-store = true;
    };

    # Plain `nix.gc` for hosts that do not use nh (nh.clean replaces it).
    nix-gc = {
      nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
      };
    };

    nh = {config, ...}: {
      programs.nh = {
        enable = true;
        flake = "/etc/nixos"; # replaces the NH_FLAKE sessionVariable
        clean = {
          enable = true;
          dates = "weekly";
          extraArgs = "--keep-since 7d --keep 5";
        };
      };

      # Dedupe the store on a timer instead of on every build
      nix.optimise.automatic = true;

      # nh.clean replaces nix.gc, so don't run both
      assertions = [
        {
          assertion = !config.nix.gc.automatic;
          message = "nh.clean and nix.gc.automatic are both enabled; use only one.";
        }
      ];
    };

    # nixpkgs policy, split so each host opts in to exactly what it needs.
    #
    # NOTE: `nixpkgs.config` is merged with `recursiveUpdate`, so lists such as
    # `permittedInsecurePackages` from different aspects do NOT concatenate - the
    # last one wins. That is why the Electron versions are offered as ready-made
    # combinations instead of one aspect per version.
    unfree = {
      nixpkgs.config.allowUnfree = true;
    };

    allow-unsupported-system = {
      nixpkgs.config.allowUnsupportedSystem = true;
    };

    # Electron 39 only
    insecure-electron-39 = {
      nixpkgs.config.permittedInsecurePackages = ["electron-39.8.10"];
    };

    # Electron 39 and 40
    insecure-electron = {
      nixpkgs.config.permittedInsecurePackages = [
        "electron-39.8.10"
        "electron-40.10.5"
      ];
    };

    # Makes the `pkgs-stable` module argument (nixos-25.05) available to every
    # other NixOS aspect.
    pkgs-stable = {pkgs, ...}: {
      _module.args.pkgs-stable = import inputs.nixpkgs-stable {
        inherit (pkgs.stdenv.hostPlatform) system;
        config = {
          allowUnfree = true;
          allowUnsupportedSystem = true;
        };
      };
    };

    # Run unpatched Linux binaries. Hosts add their own `programs.nix-ld.libraries`.
    nix-ld = {
      programs.nix-ld.enable = true;
    };

    # The deploy-rs CLI. The deploy nodes themselves are generated in
    # modules/flake/hosts.nix.
    deploy-rs = {pkgs, ...}: {
      environment.systemPackages = [
        inputs.deploy-rs.packages.${pkgs.stdenv.hostPlatform.system}.deploy-rs
      ];
    };

    # NixOS integration for home-manager. Which home-manager modules a host loads
    # is decided per host: `home-manager.users.<name>.imports = [ ... ]` with
    # entries from `flake.modules.homeManager`.
    home-manager = {config, ...}: {
      imports = [inputs.home-manager.nixosModules.home-manager];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "hm-backup";
        users.${username}.home = {
          inherit username;
          homeDirectory = "/home/${username}";
          stateVersion = config.system.stateVersion;
        };
      };
    };
  };
}
