{
  flake.modules.nixos = {
    # Ports used by the desktop apps and services on these machines:
    # KDE Connect, Plex, Sunshine/Moonlight, VNC, Mumble, MQTT, ...
    firewall = {
      networking.firewall = {
        enable = true;
        allowPing = true;
        allowedTCPPortRanges = [
          {
            from = 1714;
            to = 1764;
          } # KDE Connect
        ];
        allowedTCPPorts = [22 4747 32400 32500 47984 47989 47990 48010 5900 8082 8085 64738 1883 8883 990 2021];
        allowedUDPPortRanges = [
          {
            from = 1714;
            to = 1764;
          } # KDE Connect
          {
            from = 47998;
            to = 48000;
          }
          {
            from = 8000;
            to = 8010;
          }
        ];
        allowedUDPPorts = [4747 8082 8085 32400 32500 64738 1990 2021];
      };
    };

    firewall-port-8000 = {
      networking.firewall.allowedTCPPorts = [8000];
      networking.firewall.allowedUDPPorts = [8000];
    };
  };
}
