# Game streaming host (Moonlight clients connect to this).
{
  flake.modules.nixos.sunshine = {
    services.sunshine = {
      enable = true;
      capSysAdmin = true;
      openFirewall = true;
      autoStart = true;
      settings = {
        capture = "kms";
        output_name = "1";
      };
    };
  };
}
