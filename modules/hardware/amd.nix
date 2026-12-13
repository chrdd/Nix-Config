{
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
        nvtopPackages.amd
        vdpauinfo
        vulkan-tools
      ];
    };
  };
}
