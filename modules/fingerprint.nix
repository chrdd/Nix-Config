let
  mkTod = driver: {pkgs, ...}: {
    services.fprintd = {
      enable = true;
      tod = {
        enable = true;
        driver = pkgs.${driver};
      };
    };

    # Start fprintd at boot instead of on first use (the usual workaround for
    # a failed first scan with TOD drivers).
    systemd.services.fprintd = {
      wantedBy = ["multi-user.target"];
      serviceConfig.Type = "simple";
    };
  };
in {
  flake.modules.nixos = {
    # Fingerprint login (sudo, lock screen, login manager) through fprintd.
    #
    # 1. Add `fingerprint` to the host. That alone is enough for readers that
    #    upstream libfprint supports.
    # 2. If `fprintd-enroll` says "No devices available", find the reader's USB ID
    #    with `lsusb` and ALSO add the matching driver aspect below (never more
    #    than one).
    #
    #    27c6:550a                 fingerprint-goodix-550a  (ThinkPad E14/E15/E16 Gen 1, ThinkBook)
    #    27c6:5xxx (older Goodix)  fingerprint-goodix
    #    04f3:0c4b                 fingerprint-elan
    #
    # Then enrol with `fprintd-enroll` (as your user, not root) and check with
    # `fprintd-verify`.
    # Elan 04f3:0c4b
    fingerprint = {
      services.fprintd.enable = true;
    };

    fingerprint-goodix-550a = mkTod "libfprint-2-tod1-goodix-550a";

    # Goodix 27c6:550a, from Lenovo
    fingerprint-goodix = mkTod "libfprint-2-tod1-goodix";

    fingerprint-elan = mkTod "libfprint-2-tod1-elan";
  };
}
