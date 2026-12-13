{
  flake.modules.nixos.locale = let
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
}
