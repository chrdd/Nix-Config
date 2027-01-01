# Desktop session: Plasma, Hyprland, display manager and desktop integration.
{
  config,
  inputs,
  ...
}: let
  inherit (config.flake.meta.owner) username;
in {
  flake.modules.nixos = {
    plasma = {pkgs, ...}: {
      services.desktopManager.plasma6.enable = true;
      services.displayManager.sddm.enable = true;

      # Configure keymap in X11
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      environment.systemPackages = [pkgs.kdePackages.plasma-browser-integration];
    };

    # X11 server (needed for X11 sessions, xrdp and friends)
    xserver = {
      services.xserver.enable = true;
    };

    sddm-wayland = {
      services.displayManager.sddm.wayland.enable = true;
    };

    sddm-astronaut = {pkgs, ...}: {
      environment.systemPackages = [pkgs.sddm-astronaut];
      services.displayManager.sddm.theme = "sddm-astronaut-theme";
    };

    autologin = {
      services.displayManager = {
        autoLogin.enable = true;
        autoLogin.user = username;
      };
    };

    # NOTE: needs the `hyprland` flake input, which is commented out in flake.nix.
    hyprland = {pkgs, ...}: {
      programs.hyprland = {
        enable = true;
        package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
        xwayland.enable = true;
        withUWSM = true;
      };
      environment.sessionVariables.NIXOS_OZONE_WL = "1";
      environment.sessionVariables.WLR_NO_HARDWARE_CURSORS = "1";

      # programs.waybar.enable = true;
      services.hypridle.enable = true;
      environment.systemPackages = with pkgs; [
        hyprcursor
        hyprlock
        hyprpaper
        hyprpicker
        hypridle
        hyprpolkitagent
        rofi
        dunst
      ];
      nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
      };
      xdg.portal = {
        enable = true;
        # extraPortals = with pkgs; [xdg-desktop-portal-hyprland];
      };
    };

    thunar = {pkgs, ...}: {
      programs.thunar.enable = true;
      programs.thunar.plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };

    kdeconnect = {
      programs.kdeconnect.enable = true;
    };
  };

  flake.modules.homeManager = {
    plasma = {
      imports = [inputs.plasma-manager.homeModules.plasma-manager];

      programs.plasma = {
        enable = true;

        workspace = {
          theme = "Orchis-dark"; # Plasma style
          colorScheme = "OrchisDark";
          widgetStyle = "Union";
          iconTheme = "Papirus-Dark";
          cursor = {
            theme = "FossaCursors";
            size = 24;
          };
          windowDecorations = {
            library = "org.kde.kwin.aurorae";
            theme = "__aurorae__svg__Orchis-dark";
          };
        };

        fonts.general = {
          family = "Noto Sans";
          pointSize = 10;
        };

        configFile.kdeglobals.General.TerminalApplication = "alacritty";
      };

      # Default apps. Replace the IDs with the ones in your ~/.config/mimeapps.list
      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "x-scheme-handler/http" = "helium.desktop";
          "x-scheme-handler/https" = "helium.desktop";
          "text/html" = "helium.desktop";

          "x-scheme-handler/mailto" = "userapp-Thunderbird-EYYFW3.desktop";
          "x-scheme-handler/mid" = "userapp-Thunderbird-EYYFW3.desktop";
          "message/rfc822" = "userapp-Thunderbird-EYYFW3.desktop";
          "x-scheme-handler/net.thunderbird" = "userapp-Thunderbird-2WDHW3.desktop";
        };
      };
    };
  };
}
