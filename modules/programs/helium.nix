{inputs, ...}: {
  flake.modules.nixos.helium = {pkgs, ...}: {
    environment.systemPackages = [
      inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };

  flake.modules.homeManager.helium = {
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
}
