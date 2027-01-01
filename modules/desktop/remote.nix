# Remote desktop and game streaming.
{
  flake.modules.nixos = {
    rdp = {
      # XRDP
      services.xrdp.enable = true;
      services.xrdp.defaultWindowManager = "plasma";
      services.xrdp.openFirewall = true;
    };

    # Apache Guacamole (browser-based remote desktop) in front of xrdp.
    # The user mapping lives outside the Nix store at the repo root
    # (guacamole/user-mapping.xml), read from the checkout in /etc/nixos.
    guacamole = {
      services.xserver.enable = true;
      services.displayManager.sddm.enable = true;

      services.xrdp = {
        enable = true;
        defaultWindowManager = "startplasma-x11";
        openFirewall = true;
      };

      services.guacamole-server = {
        enable = true;
        host = "127.0.0.1";

        # package = pkgs.unstable.guacamole-server; # Optional, use only when you want to use the unstable channel
      };

      services.guacamole-client = {
        enable = true;
        enableWebserver = true;
        settings = {
          guacd-port = 4822;
          guacd-hostname = "127.0.0.1";
        };
        userMappingXml = "/etc/nixos/guacamole/user-mapping.xml";
        # package = pkgs.unstable.guacamole-client; # Optional, use only when you want to use the unstable channel
      };
    };

    # Game streaming host (Moonlight clients connect to this).
    sunshine = {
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
  };
}
