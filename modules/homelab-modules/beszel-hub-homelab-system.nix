{...}: {
  flake.nixosModules."beszel-hub-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services."beszel-hub" = {
      id = 18;
      ports = [8090];

      runtime.native.configuration = {...}: {
        # ============================================================
        # BESZEL HUB (LIGHTWEIGHT HOST METRICS)
        # ============================================================

        services.beszel.hub = {
          enable = true;

          # The host-side Caddy reaches the hub over the container veth.
          host = "0.0.0.0";
          port = 8090;
        };
      };
    };
  };
}
