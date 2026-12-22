{ config, ... }: {
  services.prometheus = {
    enable = true;
    listenAddress = "127.0.0.1";
    retentionTime = "15d";

    scrapeConfigs = [
      {
        job_name = "node";
        static_configs = [
          {
            targets = [ "127.0.0.1:${toString config.services.prometheus.exporters.node.port}" ];
          }
        ];
      }
      {
        job_name = "process";
        static_configs = [
          {
            targets = [ "127.0.0.1:${toString config.services.prometheus.exporters.process.port}" ];
          }
        ];
      }
    ];

    exporters = {
      node = {
        enable = true;
        port = 9100;
        listenAddress = "127.0.0.1";
        enabledCollectors = [
          "systemd"
          "diskstats"
          "filesystem"
          "processes"
        ];
      };
      process = {
        enable = true;
        port = 9256;
        listenAddress = "127.0.0.1";
        settings.process_names = [
          {
            name = "{{.Comm}}";
            cmdline = [ ".+" ];
          }
        ];
      };
    };
  };
}
