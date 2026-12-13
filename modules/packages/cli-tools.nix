# Everyday command line utilities.
{
  flake.modules.nixos.cli-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      bottom
      dos2unix
      dysk
      fetch
      fzf
      jq
      ncdu
      nota
      ranger
      ripgrep
      tldr
      unzip
    ];
  };
}
