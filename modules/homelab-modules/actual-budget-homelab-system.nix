{...}: {
  flake.nixosModules."actual-budget-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.actual = {
      id = 23;
      ports = [3007];

      runtime.native.configuration = {...}: {
        # ============================================================
        # ACTUAL BUDGET (PERSONAL FINANCE)
        # ============================================================

        services.actual = {
          enable = true;

          settings = {
            # The host-side Caddy reaches the container over its veth.
            hostname = "0.0.0.0";
            port = 3007;
          };
        };
      };
    };
  };
}
