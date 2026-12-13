# AMD GPU control daemon.
{
  flake.modules.nixos.lact = {pkgs, ...}: {
    services.lact.enable = true;

    environment.systemPackages = [pkgs.lact];
    hardware.amdgpu.overdrive.enable = true;

    # NOTE: carried over unchanged. This unit has no ExecStart, so it does
    # nothing; the real daemon is `lactd` from `services.lact` above.
    systemd.services.lact = {
      description = "AMDGPU Control Daemon";
      after = ["multi-user.target"];
      wantedBy = ["multi-user.target"];
      # serviceConfig = {
      #   ExecStart = "${pkgs.lact}/bin/lact daemon";
      # };
      enable = true;
    };
  };
}
