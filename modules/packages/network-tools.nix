# Network clients, file transfer and privacy tools.
{
  flake.modules.nixos.network-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      cifs-utils
      # deluged
      filezilla
      samba
      speedtest-cli
      sshfs
      tautulli
      tor
      tor-browser
      wireshark
    ];
  };
}
