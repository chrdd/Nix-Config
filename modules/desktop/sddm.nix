{
  flake.modules.nixos = {
    sddm-wayland = {
      services.displayManager.sddm.wayland.enable = true;
    };

    sddm-astronaut = {pkgs, ...}: {
      environment.systemPackages = [pkgs.sddm-astronaut];
      services.displayManager.sddm.theme = "sddm-astronaut-theme";
    };
  };
}
