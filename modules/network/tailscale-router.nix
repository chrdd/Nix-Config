{
  flake.modules.nixos.tailscale-router = {
    config,
    lib,
    ...
  }: let
    cfg = config.tailscaleRouter;
  in {
    options.tailscaleRouter = {
      enable = lib.mkEnableOption "Tailscale subnet router and peer relay";

      advertiseRoutes = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [];
        example = ["192.168.1.0/24"];
        description = "LAN subnets to advertise to the tailnet.";
      };

      exitNode = lib.mkEnableOption "advertising this host as an exit node";

      relayPort = lib.mkOption {
        type = lib.types.port;
        default = 40000;
        description = "UDP port for the peer relay.";
      };
    };

    config = lib.mkIf cfg.enable {
      services.tailscale = {
        enable = true;
        openFirewall = true;
        useRoutingFeatures = "server"; # enables IP forwarding
        extraSetFlags = [
          "--advertise-routes=${lib.concatStringsSep "," cfg.advertiseRoutes}"
          "--advertise-exit-node=${lib.boolToString cfg.exitNode}"
          "--relay-server-port=${toString cfg.relayPort}"
        ];
      };

      networking.firewall.allowedUDPPorts = [cfg.relayPort];
    };
  };
}
