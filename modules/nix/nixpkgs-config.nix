# nixpkgs policy, split so each host opts in to exactly what it needs.
#
# NOTE: `nixpkgs.config` is merged with `recursiveUpdate`, so lists such as
# `permittedInsecurePackages` from different aspects do NOT concatenate - the
# last one wins. That is why the Electron versions are offered as ready-made
# combinations instead of one aspect per version.
{
  flake.modules.nixos = {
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
  };
}
