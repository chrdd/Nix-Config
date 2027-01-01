# CPUs, GPUs and other devices.
{config, ...}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    amd-cpu = {
      hardware.cpu.amd.updateMicrocode = true;
    };

    amd-gpu = {pkgs, ...}: {
      boot.initrd.kernelModules = ["amdgpu"];
      services.xserver.videoDrivers = ["modesetting"];

      hardware.amdgpu = {
        opencl.enable = true;
        overdrive.enable = true;
      };

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          libva-vdpau-driver
          libvdpau-va-gl
          rocmPackages.clr.icd # OpenCL support
        ];
      };

      # GPU diagnostics and monitoring
      environment.systemPackages = with pkgs; [
        btop-rocm
        clinfo
        libva-utils
        mesa-demos
        nvtop
        vdpauinfo
        vulkan-tools
      ];
    };

    intel-cpu = {
      hardware.cpu.intel.updateMicrocode = true;
    };

    # Intel GPU / media acceleration
    intel-gpu = {pkgs, ...}: {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          intel-media-driver # VAAPI for 12th gen+ (Arc/Xe graphics)
          intel-compute-runtime # OpenCL
          vpl-gpu-rt # Intel VPL for hardware video decode
        ];
      };
    };

    # AMD GPU control daemon.
    lact = {pkgs, ...}: {
      services.lact.enable = true;

      environment.systemPackages = [pkgs.lact];
      hardware.amdgpu.overdrive.enable = true;

      # NOTE: carried over unchanged. This unit has no ExecStart, so it does
      # nothing; the real daemon is `lactd` from `services.lact` above.
      systemd.services.lact = {
        description = "AMDGPU Control Daemon";
        after = ["multi-user.target"];
        wantedBy = ["multi-user.target"];
        # serviceConfig = {
        #   ExecStart = "${pkgs.lact}/bin/lact daemon";
        # };
        enable = true;
      };
    };

    # ROCm/HIP runtime exposed at /opt/rocm for tools that expect it there.
    hip = {pkgs, ...}: {
      systemd.tmpfiles.rules = let
        rocmEnv = pkgs.symlinkJoin {
          name = "rocm-combined";
          paths = with pkgs.rocmPackages; [
            rocblas
            hipblas
            clr
          ];
        };
      in [
        "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
      ];
    };

    razer = {
      hardware.openrazer.enable = true;
      users.users.${username}.extraGroups = ["openrazer"];
    };

    smartd = {
      services.smartd = {
        enable = true;
        devices = [
          {
            device = "/dev/disk/by-id/nvme-CT1000P3SSD8_24384B5D3AAA";
          }
        ];
      };
    };

    # Virtual webcam (v4l2loopback) and virtual microphone (snd-aloop), e.g. for
    # OBS output.
    virtual-camera = {config, ...}: {
      boot = {
        extraModulePackages = with config.boot.kernelPackages; [
          v4l2loopback.out
        ];
        kernelModules = [
          # Virtual Camera
          "v4l2loopback"
          # Virtual Microphone, built-in
          "snd-aloop"
        ];
        extraModprobeConfig = ''options v4l2loopback devices=1 video_nr=1 card_label="Virtual Cam" exclusive_caps=1 '';
      };
    };
  };
}
