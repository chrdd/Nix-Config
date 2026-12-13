{
  flake.modules.nixos.rdp = {
    # XRDP
    services.xrdp.enable = true;
    services.xrdp.defaultWindowManager = "plasma";
    services.xrdp.openFirewall = true;
  };
}
