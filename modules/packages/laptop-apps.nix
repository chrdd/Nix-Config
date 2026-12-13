# Extras shared by the two laptops.
{
  flake.modules.nixos.laptop-apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      btop
      dig
      discord
      git
      mumble
      nixd
      powershell
      python315
      splix
      tailscale
      tmux
      vscodium
    ];
  };
}
