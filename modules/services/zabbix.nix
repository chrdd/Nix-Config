# Zabbix agent reporting to the monitoring server.
{
  flake.modules.nixos.zabbix-agent = {
    config,
    lib,
    ...
  }: {
    options.zabbix-agent.hostname = lib.mkOption {
      type = lib.types.str;
      description = "Host name this machine is registered under in Zabbix (e.g. \"PC\" or \"Laptop\").";
    };

    config = {
      services.zabbixAgent = {
        enable = true;
        server = "100.66.123.77";

        listen = {
          port = 10050;
        };

        settings = {
          Hostname = config.zabbix-agent.hostname;
          ServerActive = "100.66.123.77";
          RefreshActiveChecks = 120;
          Timeout = 10;
          LogFileSize = 10;
        };
      };

      networking.firewall.allowedTCPPorts = [10050];
    };
  };
}
