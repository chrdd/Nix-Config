{
  flake.modules.nixos = {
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
  };
}
