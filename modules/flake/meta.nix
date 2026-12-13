# Facts about the person who owns these machines, defined once and read by
# any module through `config.flake.meta.owner`.
{lib, ...}: let
  inherit (lib) mkOption types;
in {
  options.flake.meta.owner = {
    username = mkOption {
      type = types.str;
      description = "Login name of the primary user on every host.";
    };
    name = mkOption {
      type = types.str;
      description = "Name used for git commits.";
    };
    email = mkOption {
      type = types.str;
      description = "Email used for git commits.";
    };
    sshPublicKey = mkOption {
      type = types.str;
      description = "Public key allowed to log in over SSH on headless hosts.";
    };
  };

  config.flake.meta.owner = {
    username = "octavian";
    name = "Octavian";
    email = "soctavianstefan@gmail.com";
    sshPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIODosyp08InREVgPGzAGGv7VeHW5CRfzeSYWt01Ao56C soctavianstefan@gmail.com";
  };
}
