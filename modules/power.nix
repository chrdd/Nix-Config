# Power, thermals and suspend.
{
  flake.modules.nixos = {
    auto-cpufreq = {
      services.auto-cpufreq = {
        enable = true;
        settings = {
          battery = {
            governor = "powersave";
            turbo = "auto";
          };
          charger = {
            governor = "performance";
            turbo = "auto";
          };
        };
      };
    };

    tlp = {
      services.tlp = {
        enable = true;
        settings = {
          CPU_SCALING_GOVERNOR_ON_AC = "performance";
          CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

          CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
          CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

          # CPU_MIN_PERF_ON_AC = 0;
          # CPU_MAX_PERF_ON_AC = 100;
          # CPU_MIN_PERF_ON_BAT = 0;
          # CPU_MAX_PERF_ON_BAT = 20;

          #Optional helps save long term battery health
          START_CHARGE_THRESH_BAT0 = 20; # 40 and below it starts to charge
          STOP_CHARGE_THRESH_BAT0 = 80; # 80 and above it stops charging
        };
      };
    };

    # Overheating prevention on Intel CPUs
    thermald = {
      services.thermald.enable = true;
    };

    # Suspend, then wake after an hour and hibernate if nobody came back.
    suspend-then-hibernate = {pkgs, ...}: let
      hibernateEnvironment = {
        HIBERNATE_SECONDS = "3600";
        HIBERNATE_LOCK = "/var/run/autohibernate.lock";
      };
    in {
      systemd.services."awake-after-suspend-for-a-time" = {
        description = "Sets up the suspend so that it'll wake for hibernation";
        wantedBy = ["suspend.target"];
        before = ["systemd-suspend.service"];
        environment = hibernateEnvironment;
        script = ''
          curtime=$(date +%s)
          echo "$curtime $1" >> /tmp/autohibernate.log
          echo "$curtime" > $HIBERNATE_LOCK
          ${pkgs.util-linux}/bin/rtcwake -m no -s $HIBERNATE_SECONDS
        '';
        serviceConfig.Type = "simple";
      };
      systemd.services."hibernate-after-recovery" = {
        description = "Hibernates after a suspend recovery due to timeout";
        wantedBy = ["suspend.target"];
        after = ["systemd-suspend.service"];
        environment = hibernateEnvironment;
        script = ''
          curtime=$(date +%s)
          sustime=$(cat $HIBERNATE_LOCK)
          rm $HIBERNATE_LOCK
          if [ $(($curtime - $sustime)) -ge $HIBERNATE_SECONDS ] ; then
            systemctl hibernate
          else
            ${pkgs.util-linux}/bin/rtcwake -m no -s 1
          fi
        '';
        serviceConfig.Type = "simple";
      };
    };
  };
}
