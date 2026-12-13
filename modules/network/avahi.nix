{
  flake.modules.nixos = {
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
  };
}
