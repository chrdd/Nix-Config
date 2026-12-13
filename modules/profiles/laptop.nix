# Shared by the two laptops (Acer and Thinkpad).
{config, ...}: {
  flake.modules.nixos.laptop = {
    imports = with config.flake.modules.nixos; [
      allow-unsupported-system
      boot-systemd
      kate
      laptop-apps
      mtr
      wireless
    ];
  };
}
