  {
  flake.modules.nixos.thinkpad = {
    pkgs,
    pkgs-stable,
    ...
  }: {
    programs.nix-ld.libraries = with pkgs; [
      freetype
      gfortran.libc # libgfortran
      glib
      libGL
      libxcb
      libxkbcommon
      openssl
      stdenv.cc.cc.lib
      libICE
      libSM
      libX11
      libXau
      libXext
      zlib
    ];

    environment.systemPackages = with pkgs; [
      ansible
      bc
      brightnessctl
      crossmacro
      davinci-resolve
      feishin
      kdePackages.kdenlive
      kdePackages.krdc
      kdePackages.krdp
      moonlight-qt
      pkgs-stable.anydesk
      pkgs-stable.bitwarden-desktop
      pkgs-stable.freecad
      rivalcfg
      # rustdesk
      teams-for-linux
      winboat
      zip
      zoom-us
    ];

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-compute-runtime # For Intel 12th Gen and newer
        # intel-compute-runtime-legacy1 # For Intel Gen 8, 9, 11
      ];
    };
  };
}
