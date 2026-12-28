{ ...}: {
  flake.nixosModules."adguard-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.adguard = {
      id = 16;
      ports = [3000];

      runtime.native.configuration = {lib, ...}: {
        # ============================================================
        # ADGUARD HOME (DNS SINKHOLE)
        # ============================================================

        services.adguardhome = {
          enable = true;

          # The host-side Caddy exposes the UI; the container firewall only
          # needs the proxied port.
          openFirewall = false;

          settings = {
            http.address = lib.mkForce "0.0.0.0:3000";

            dns = {
              bind_hosts = ["0.0.0.0"];
              port = 53;
              upstream_dns = [
                "https://dns.quad9.net/dns-query"
                "https://cloudflare-dns.com/dns-query"
              ];
              bootstrap_dns = [
                "9.9.9.10"
                "1.1.1.1"
              ];
            };

            filtering = {
              protection_enabled = true;
              filtering_enabled = true;

              filters = [
                {
                  enabled = true;
                  url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_1.txt";
                  name = "AdGuard DNS filter";
                  id = 1;
                }
                {
                  enabled = true;
                  url = "https://adguardteam.github.io/HostlistsRegistry/assets/filter_2.txt";
                  name = "AdAway Default Blocklist";
                  id = 2;
                }
              ];
            };

            querylog = {
              enabled = true;
              interval = "2160h";
            };

            statistics = {
              enabled = true;
              interval = "2160h";
            };
          };
        };
      };
    };
  };
}
