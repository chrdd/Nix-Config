# Virtual machine tooling, plus UEFI firmware descriptions where QEMU-based
# tools expect to find them.
{
  flake.modules.nixos.vm-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      qemu
      quickemu
      virtio-win
    ];

    # UEFI firmware support for virtual machines
    systemd.tmpfiles.rules = ["L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware"];
  };
}
