{...}: {
  flake.nixosModules."prometheus-monitoring-system" = {...}: {
    # ================================================================
    # PROMETHEUS
    # ================================================================

    services.prometheus = {
      enable = true;

      listenAddress = "127.0.0.1";
      port = 9090;
      retentionTime = "15d";

      scrapeConfigs = [
        {
          job_name = "prometheus";
          static_configs = [
            {targets = ["127.0.0.1:9090"];}
          ];
        }
        {
          job_name = "node";
          static_configs = [
            {targets = ["127.0.0.1:9100"];}
          ];
        }
        {
          job_name = "systemd";
          static_configs = [
            {targets = ["127.0.0.1:9558"];}
          ];
        }
      ];
    };

    # ================================================================
    # EXPORTERS
    # ================================================================

    services.prometheus.exporters.node = {
      enable = true;
      listenAddress = "127.0.0.1";
      enabledCollectors = [
        "systemd"
        "processes"
        "tcpstat"
        "pressure"
      ];
    };

    services.prometheus.exporters.systemd.enable = true;
  };
}
