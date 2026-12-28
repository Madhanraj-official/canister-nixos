{ ...}: {
  flake.nixosModules."headscale-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.headscale = {
      id = 17;
      ports = [8080];

      runtime.native.configuration = {...}: {
        # ============================================================
        # HEADSCALE (SELF-HOSTED TAILNET CONTROL SERVER)
        # ============================================================

        services.headscale = {
          enable = true;

          # The host-side Caddy reaches Headscale over the container veth.
          address = "0.0.0.0";
          port = 8080;

          settings = {
            server_url = "http://headscale.home.arpa";

            dns = {
              # MagicDNS names will be `<node>.homelab.internal`.
              base_domain = "homelab.internal";

              # Headscale overrides client DNS by default, so it must hand out
              # at least one resolver.
              nameservers.global = [
                "1.1.1.1"
                "9.9.9.9"
              ];
            };
          };
        };
      };
    };
  };
}
