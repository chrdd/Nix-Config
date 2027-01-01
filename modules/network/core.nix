# Everyday networking: NetworkManager, Tailscale, SSH, mDNS and firewall.
{
  flake.modules.nixos = {
    networkmanager = {
      networking.networkmanager.enable = true;
    };

    wireless = {
      # Enables wireless support via wpa_supplicant.
      networking.wireless.enable = true;
    };

    tailscale = {
      services.tailscale.enable = true;
    };

    openssh = {
      services.openssh.enable = true;
    };

    # Key-only logins, no root. For headless hosts.
    openssh-hardened = {
      services.openssh.settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    avahi = {
      services.avahi = {
        enable = true;
        settings.publish = {
          disable-publishing = false;
          publish-addresses = true;
        };
      };
    };

    # Let user applications publish their own services (desktops only).
    avahi-user-services = {
      services.avahi.settings.publish.disable-user-service-publishing = false;
    };

    # Resolve .local names through nss-mdns and open the mDNS port.
    avahi-mdns = {
      services.avahi = {
        nssmdns4 = true;
        openFirewall = true;
      };
    };

    # Chromecast/gnomecast style casting: mDNS discovery plus streaming ports.
    cast = {
      services.avahi.enable = true;

      networking.firewall = {
        allowedUDPPorts = [5353]; # For device discovery
        allowedUDPPortRanges = [
          {
            from = 32768;
            to = 61000;
          }
        ]; # For Streaming
        allowedTCPPorts = [8010]; # For gnomecast server
      };
    };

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
