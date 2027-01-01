# Base system: boot, kernel, locale, users, firmware, fonts and swap.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    # Run (and build for) aarch64 machines such as the Pi via QEMU.
    binfmt-aarch64.boot.binfmt.emulatedSystems = ["aarch64-linux"];

    boot-systemd = {
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
    };

    kernel-latest = {pkgs, ...}: {
      boot.kernelPackages = pkgs.linuxPackages_latest;
    };

    ntfs = {pkgs, ...}: {
      boot.supportedFilesystems = ["ntfs"];
      environment.systemPackages = [pkgs.ntfs3g];
    };

    locale = let
      ro = "ro_RO.UTF-8";
    in {
      i18n = {
        defaultLocale = "en_US.UTF-8";
        extraLocaleSettings = {
          LC_ADDRESS = ro;
          LC_IDENTIFICATION = ro;
          LC_MEASUREMENT = ro;
          LC_MONETARY = ro;
          LC_NAME = ro;
          LC_NUMERIC = ro;
          LC_PAPER = ro;
          LC_TELEPHONE = ro;
          LC_TIME = ro;
        };
      };
    };

    timezone = {
      time.timeZone = "Europe/Bucharest";
    };

    # The primary account, present on every host.
    user = {
      users.users.${username} = {
        isNormalUser = true;
        description = username;
        extraGroups = ["wheel"];
      };
    };

    # Extra groups for hosts that are used interactively at a desk.
    desktop-user = {
      users.users.${username}.extraGroups = [
        "networkmanager"
        "audio"
        "vboxusers"
        "dialout"
        "scanner"
        "lp"
      ];
    };

    redistributable-firmware = {
      hardware.enableRedistributableFirmware = true;
    };

    # LVFS firmware updates (motherboard, peripherals)
    fwupd = {
      services.fwupd.enable = true;
    };

    # Compressed swap in RAM. Hosts tune `zramSwap.algorithm`/`memoryPercent`.
    zram = {
      zramSwap.enable = true;
    };

    fonts = {pkgs, ...}: {
      # fonts.fontconfig.enableProfileFonts = true;
      fonts.packages = with pkgs; [
        dina-font
        fira-code
        fira-code-symbols
        # jetbrains-mono
        liberation_ttf
        mplus-outline-fonts.githubRelease
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
        proggyfonts
      ];
    };

    printing = {
      services.printing.enable = true;
    };

    # Volume keys handled by the kernel-level key daemon (works without a
    # desktop session).
    media-keys = {pkgs, ...}: {
      services.actkbd = {
        enable = true;
        bindings = [
          {
            keys = [115];
            events = ["key"];
            command = "${pkgs.alsa-utils}/bin/amixer -q set Master 5%+";
          }
          {
            keys = [114];
            events = ["key"];
            command = "${pkgs.alsa-utils}/bin/amixer -q set Master 5%-";
          }
          {
            keys = [113];
            events = ["key"];
            command = "${pkgs.alsa-utils}/bin/amixer -q set Master toggle";
          }
        ];
      };
    };
  };
}
