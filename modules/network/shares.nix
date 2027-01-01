# Network file shares (NFS and Samba).
{
  flake.modules.nixos = {
    # TrueNAS NFS shares, mounted on first access.
    nas = {
      config,
      lib,
      ...
    }: let
      cfg = config.nas;

      # Path on the server for a given subfolder of the export
      remotePath = sub:
        if sub == ""
        then cfg.exportRoot
        else "${cfg.exportRoot}/${sub}";
    in {
      options.nas = {
        server = lib.mkOption {
          type = lib.types.str;
          default = "100.66.123.77";
          description = "TrueNAS address (Tailscale IP, LAN IP or resolvable hostname).";
        };

        exportRoot = lib.mkOption {
          type = lib.types.str;
          default = "/mnt/Media";
          description = "Path of the NFS share as configured on TrueNAS.";
        };

        mounts = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = {
            "/mnt/nas/general" = "General";
            "/mnt/nas/music" = "Music";
          };
          example = {"/mnt/nas/all" = "";};
          description = ''
            Local mount point -> subfolder of the export.
            Use "" to mount the whole export.
          '';
        };

        extraOptions = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [];
          example = ["ro"];
          description = "Extra mount options appended to the defaults.";
        };
      };

      config = {
        boot.supportedFilesystems = ["nfs"];

        fileSystems =
          lib.mapAttrs (_: sub: {
            device = "${cfg.server}:${remotePath sub}";
            fsType = "nfs";
            options =
              [
                "nfsvers=4.2"
                "noauto" # don't mount at boot
                "x-systemd.automount" # mount on first access
                "x-systemd.idle-timeout=600" # unmount after 10 min idle
                "x-systemd.mount-timeout=10s" # don't hang when the NAS is unreachable
                "_netdev" # wait for the network
              ]
              ++ cfg.extraOptions;
          })
          cfg.mounts;
      };
    };

    nfs = {
      boot.supportedFilesystems = ["nfs"];
    };

    # Samba (CIFS) client mounting //192.168.3.8/Media at /mnt/share.
    # Credentials are generated at boot from /etc/nixos/secrets/smbsecrets.json.
    samba = {pkgs, ...}: let
      secretsFile = "/etc/nixos/secrets/smbsecrets.json";
      credentialsFile = "/etc/nixos/smb-secrets";
    in {
      environment.systemPackages = [pkgs.cifs-utils pkgs.jq];

      systemd.tmpfiles.rules = [
        "d /mnt/share 0755 root root -"
      ];

      systemd.services.generate-smb-credentials = {
        description = "Generate CIFS credentials from secrets.json";
        wantedBy = ["remote-fs-pre.target"];
        before = ["remote-fs-pre.target"];
        after = ["network-online.target"];
        wants = ["network-online.target"];
        script = ''
          set -eu

          # Check if secrets file exists and is readable
          if [ ! -f "${secretsFile}" ]; then
            echo "Error: Secrets file ${secretsFile} not found"
            exit 1
          fi

          # Extract credentials from JSON
          USER=$(${pkgs.jq}/bin/jq -r '.username' "${secretsFile}")
          PASS=$(${pkgs.jq}/bin/jq -r '.password' "${secretsFile}")
          DOMAIN=$(${pkgs.jq}/bin/jq -r '.domain // "WORKGROUP"' "${secretsFile}")

          # Validate that we got actual values (not null)
          if [ "$USER" = "null" ] || [ "$PASS" = "null" ]; then
            echo "Error: Could not extract username or password from secrets file"
            exit 1
          fi

          # Generate credentials file
          echo "username=$USER" > "${credentialsFile}"
          echo "password=$PASS" >> "${credentialsFile}"
          echo "domain=$DOMAIN" >> "${credentialsFile}"
          chmod 0400 "${credentialsFile}"

          echo "SMB credentials generated successfully"
        '';
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
      };

      fileSystems."/mnt/share" = {
        device = "//192.168.3.8/Media";
        fsType = "cifs";
        options = let
          automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s";
          cifs_opts = "credentials=${credentialsFile},vers=3.0,uid=1000,gid=100,file_mode=0644,dir_mode=0755";
        in ["${automount_opts},${cifs_opts}"];
      };
    };
  };
}
