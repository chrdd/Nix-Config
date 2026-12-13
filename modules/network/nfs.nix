{
  flake.modules.nixos.nfs = {
    boot.supportedFilesystems = ["nfs"];
  };
}
