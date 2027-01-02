{
  # the host that sends magic packets
  flake.modules.nixos.wol-sender = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.wolSender;
  in {
    options.wolSender = {
      enable = lib.mkEnableOption "wake-<name> commands";
      broadcast = lib.mkOption {
        type = lib.types.str;
        example = "192.168.3.255";
      };
      targets = lib.mkOption {
        type = lib.types.attrsOf lib.types.str;
        default = {};
        description = "Host name to MAC address.";
      };
    };

    config = lib.mkIf cfg.enable {
      environment.systemPackages =
        lib.mapAttrsToList (
          name: mac:
            pkgs.writeShellScriptBin "wake-${name}" ''
              exec ${lib.getExe pkgs.wakeonlan} -i ${cfg.broadcast} ${mac}
            ''
        )
        cfg.targets;
    };
  };

  # the host to be woken
  flake.modules.nixos.wol-target = {
    config,
    lib,
    ...
  }: let
    cfg = config.wolTarget;
  in {
    options.wolTarget = {
      enable = lib.mkEnableOption "Wake-on-LAN";
      interface = lib.mkOption {
        type = lib.types.str;
        example = "enp4s0";
      };
    };

    config = lib.mkIf cfg.enable {
      networking.interfaces.${cfg.interface}.wakeOnLan.enable = true;
      # stops NetworkManager from overriding it (64 = magic packet)
      networking.networkmanager.settings.connection."ethernet.wake-on-lan" = 64;
    };
  };
}
