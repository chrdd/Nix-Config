# Virtual webcam (v4l2loopback) and virtual microphone (snd-aloop), e.g. for
# OBS output.
{
  flake.modules.nixos.virtual-camera = {config, ...}: {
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
}
