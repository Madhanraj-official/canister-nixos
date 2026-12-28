{...}: {
  flake.nixosModules."uptime-kuma-monitoring-system" = {...}: {
    # ================================================================
    # UPTIME KUMA
    # ================================================================

    services.uptime-kuma = {
      enable = true;

      settings = {
        HOST = "127.0.0.1";
        PORT = "3001";
        NODE_ENV = "production";
        UPTIME_KUMA_DB_TYPE = "sqlite";
      };
    };
  };
}
