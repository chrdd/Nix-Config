# Orion: boot, storage and performance tuning.
{
  flake.modules.nixos.orion = {
    boot = {
      tmp.cleanOnBoot = true;
      loader = {
        efi.canTouchEfiVariables = true;
        grub = {
          device = "nodev";
          efiSupport = true;
          enable = true;
          useOSProber = true;
          timeoutStyle = "menu";
          configurationLimit = 10;
        };
        timeout = 5;
      };
    };

    powerManagement.cpuFreqGovernor = "performance";
    programs.gamemode.enable = true;

    zramSwap = {
      algorithm = "zstd";
      memoryPercent = 30; # share of RAM used as fast compressed swap
    };

    # Cap the nix daemon so a runaway build can't take the whole machine down.
    systemd.services.nix-daemon.serviceConfig = {
      MemoryHigh = "16G"; # soft: kernel starts reclaiming/throttling here
      MemoryMax = "20G"; # hard: OOM-killer kills processes in this cgroup only
    };

    # LUKS + Btrfs on NVMe
    boot.initrd.luks.devices."crypted" = {
      allowDiscards = true; # let TRIM pass through to the SSD
      bypassWorkqueues = true; # skips dm-crypt's crypto workqueues — meaningful IOPS win on NVMe
    };

    fileSystems."/".options = ["compress=zstd" "noatime" "space_cache=v2"];
    fileSystems."/home".options = ["compress=zstd" "noatime" "space_cache=v2"];
    fileSystems."/nix".options = ["compress=zstd" "noatime" "space_cache=v2"];
    fileSystems."/var/log".options = ["compress=zstd" "noatime" "space_cache=v2"];

    services.btrfs.autoScrub = {
      enable = true;
      fileSystems = ["/"];
    };

    # Extra internal drives
    fileSystems."/mnt/ssd" = {
      device = "/dev/disk/by-uuid/001f7666-11d4-42c9-a9a1-b22610c51cc6";
      fsType = "ext4";
      options = ["nofail"];
    };

    fileSystems."/mnt/games" = {
      device = "/dev/disk/by-uuid/1140de40-e759-4b96-aec3-8db0b0c98c37";
      fsType = "ext4";
      options = ["nofail"];
    };
  };
}
