{...}: {
  flake.nixosModules."grafana-monitoring-system" = {...}: {
    # ================================================================
    # GRAFANA
    # ================================================================

    services.grafana = {
      enable = true;

      settings = {
        server = {
          http_addr = "127.0.0.1";

          # 3000 is reserved for AdGuard Home on the homelab host.
          http_port = 3002;
          domain = "grafana.home.arpa";
          root_url = "http://grafana.home.arpa/";
        };

        analytics.reporting_enabled = false;

        security = {
          disable_gravatar = true;
          cookie_secure = false;

          # NixOS requires an explicit secret key. Use Grafana's file provider
          # so the key never lands in the world-readable Nix store:
          #
          #   /run/secrets/grafana-secret-key   (openssl rand -hex 32)
          #   /run/secrets/grafana-admin-pass
          secret_key = "$__file{/run/secrets/grafana-secret-key}";
          admin_password = "$__file{/run/secrets/grafana-admin-pass}";
        };
      };

      # ==============================================================
      # PROVISIONING
      # ==============================================================

      provision = {
        enable = true;

        datasources.settings.datasources = [
          {
            name = "Prometheus";
            type = "prometheus";
            access = "proxy";
            url = "http://127.0.0.1:9090";
            editable = false;
          }
          {
            name = "Loki";
            type = "loki";
            access = "proxy";
            url = "http://127.0.0.1:3100";
            editable = false;
          }
        ];
      };
    };
  };
}
