# Orion: nix-ld libraries and the packages that don't belong to a shared group.
{
  flake.modules.nixos.orion = {
    pkgs,
    pkgs-stable,
    ...
  }: {
    # Define the shared libraries that unpatched binaries will have access to
    programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      glib
      curl
      openssl

      # Required for graphical interfaces (X11 / Wayland / GL)
      xorg.libX11
      xorg.libXrandr
      xorg.libXext
      xorg.libXcursor
      xorg.libXi
      xorg.libXfixes
      libGL
      vulkan-loader
      wayland

      # Required for some hardware probers / desktop standards
      alsa-lib
      dbus
      fontconfig
      freetype
      libxkbcommon
      udev
    ];

    environment.systemPackages = with pkgs; [
      ansible
      anydesk
      bc
      bitwarden-desktop
      davinci-resolve
      feishin
      freecad
      heroic
      kdePackages.krdp
      kitty
      moonlight-qt
      rivalcfg
      tumbler
      winboat
    ];
  };
}
