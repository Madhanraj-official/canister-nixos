{...}: {
  flake.nixosModules."home-assistant-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services."home-assistant" = {
      id = 24;
      ports = [8123];

      runtime.native.configuration = {...}: {
        # ============================================================
        # HOME ASSISTANT
        # ============================================================

        services.home-assistant = {
          enable = true;

          # Home Assistant pulls in `default_config` automatically; keep the
          # extra integrations used by the homelab sensors.
          extraComponents = [
            "met"
            "esphome"
          ];

          config = {
            homeassistant = {
              name = "Home";
              latitude = 12.9716;
              longitude = 77.5946;
              elevation = 920;
              unit_system = "metric";
              time_zone = "Asia/Kolkata";
            };

            # Standard set of integrations.
            default_config = {};

            http = {
              # The host-side Caddy reaches HA over the container veth.
              server_host = "0.0.0.0";
              server_port = 8123;
              use_x_forwarded_for = true;
              # Zone traffic leaves the host as 10.100.20.254.
              trusted_proxies = ["10.100.20.254" "127.0.0.1"];
            };
          };
        };
      };
    };
  };
}
