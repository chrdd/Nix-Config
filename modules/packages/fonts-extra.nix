# Nerd/CJK fonts, installed both as fonts and as packages (as before).
{
  flake.modules.nixos.fonts-extra = {pkgs, ...}: {
    fonts.packages = with pkgs; [
      fira-code
      # jetbrains-mono
      meslo-lgs-nf
      dejavu_fonts
      liberation_ttf
      font-awesome
      hackgen-nf-font
      udev-gothic-nf
      source-han-sans
      source-han-serif
    ];

    environment.systemPackages = with pkgs; [
      hackgen-nf-font
      source-han-sans
      source-han-serif
      udev-gothic-nf
    ];
  };
}
