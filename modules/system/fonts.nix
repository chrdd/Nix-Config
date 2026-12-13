{
  flake.modules.nixos.fonts = {pkgs, ...}: {
    # fonts.fontconfig.enableProfileFonts = true;
    fonts.packages = with pkgs; [
      dina-font
      fira-code
      fira-code-symbols
      # jetbrains-mono
      liberation_ttf
      mplus-outline-fonts.githubRelease
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      proggyfonts
    ];
  };
}
