# Host registry. A host is declared by adding an entry to
# `configurations.nixos.<name>` (see modules/hosts/*/default.nix); this file
# turns those entries into `nixosConfigurations` and deploy-rs nodes.
{
  config,
  inputs,
  lib,
  self,
  ...
}: {
  options.configurations.nixos = lib.mkOption {
    default = {};
    description = "NixOS hosts, keyed by the attribute name used in `nixosConfigurations`.";
    type = lib.types.lazyAttrsOf (lib.types.submodule {
      options = {
        module = lib.mkOption {
          type = lib.types.deferredModule;
          description = "The NixOS module that describes the whole host.";
        };
        deploy = {
          address = lib.mkOption {
            type = lib.types.str;
            description = "Address deploy-rs connects to (Tailscale IP).";
          };
          interactiveSudo = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = "Ask for the sudo password when activating.";
          };
        };
      };
    });
  };

  config.flake = {
    nixosConfigurations =
      lib.mapAttrs
      (_: host: inputs.nixpkgs.lib.nixosSystem {modules = [host.module];})
      config.configurations.nixos;

    deploy.nodes =
      lib.mapAttrs
      (name: host: let
        system = self.nixosConfigurations.${name}.config.nixpkgs.hostPlatform.system;
      in {
        hostname = host.deploy.address;
        profiles.system = {
          sshUser = config.flake.meta.owner.username;
          user = "root";
          inherit (host.deploy) interactiveSudo;
          path = inputs.deploy-rs.lib.${system}.activate.nixos self.nixosConfigurations.${name};
        };
      })
      config.configurations.nixos;
  };
}
