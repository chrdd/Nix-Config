# https://github.com/gmodena/nix-flatpak
{inputs, ...}: {
  flake.modules.nixos.flatpak = {
    imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];

    services.flatpak = {
      enable = true;
      update.onActivation = true;
      packages = [
        "com.github.tchx84.Flatseal"
        "org.onlyoffice.desktopeditors"
        # "tv.plex.PlexDesktop"
        # "tv.plex.PlexHTPC"
        # "dev.vencord.Vesktop"
        # "io.github.zen_browser.zen"
      ];
    };
  };
}
