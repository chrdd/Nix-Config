# Mail and messaging clients.
{
  flake.modules.nixos.communication-apps = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      thunderbird
      zapzap
    ];
  };
}
