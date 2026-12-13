# VNC/RDP clients, servers and screen sharing.
{
  flake.modules.nixos.remote-desktop-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      deskreen
      freerdp
      kdePackages.krfb
      wayvnc
      weylus
    ];
  };
}
