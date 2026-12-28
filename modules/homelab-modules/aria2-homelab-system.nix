{...}: {
  flake.nixosModules."aria2-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.aria2 = {
      id = 25;
      ports = [6800];

      runtime.native.configuration = {...}: {
        # ============================================================
        # ARIA2 (DOWNLOAD DAEMON)
        # ============================================================

        services.aria2 = {
          enable = true;

          rpcSecretFile = "/run/secrets/aria2-rpc-token";

          settings = {
            dir = "/var/lib/aria2/Downloads";

            enable-rpc = true;
            rpc-listen-port = 6800;
            # The host-side Caddy connects over the container veth.
            rpc-listen-all = true;
            rpc-allow-origin-all = false;

            continue = true;
            file-allocation = "none";
            max-concurrent-downloads = 5;

            # BitTorrent/DHT peer range. The RPC port itself is reached through
            # Caddy; the peer range is not published on the host.
            listen-port = [
              {
                from = 6881;
                to = 6999;
              }
            ];
          };
        };

        networking.firewall = {
          allowedTCPPortRanges = [
            {
              from = 6881;
              to = 6999;
            }
          ];
          allowedUDPPortRanges = [
            {
              from = 6881;
              to = 6999;
            }
          ];
        };
      };
    };
  };
}
