# Volume keys handled by the kernel-level key daemon (works without a
# desktop session).
{
  flake.modules.nixos.media-keys = {pkgs, ...}: {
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
}
