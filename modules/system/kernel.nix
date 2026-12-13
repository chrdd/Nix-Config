{
  flake.modules.nixos = {
    kernel-latest = {pkgs, ...}: {
      boot.kernelPackages = pkgs.linuxPackages_latest;
    };

    # Run (and build for) aarch64 machines such as the Pi via QEMU.
    binfmt-aarch64.boot.binfmt.emulatedSystems = ["aarch64-linux"];

    ntfs = {pkgs, ...}: {
      boot.supportedFilesystems = ["ntfs"];
      environment.systemPackages = [pkgs.ntfs3g];
    };
  };
}
