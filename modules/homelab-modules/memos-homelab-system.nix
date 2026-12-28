{ ...}: {
  flake.nixosModules."memos-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.memos = {
      id = 22;
      ports = [5230];

      runtime.native.configuration = {...}: {
        # ============================================================
        # MEMOS (PERSONAL NOTES)
        # ============================================================

        services.memos = {
          enable = true;

          settings = {
            MEMOS_MODE = "prod";
            # The host-side Caddy reaches Memos over the container veth.
            MEMOS_ADDR = "0.0.0.0";
            MEMOS_PORT = "5230";

            MEMOS_DATA = "/var/lib/memos";
            MEMOS_DRIVER = "sqlite";

            MEMOS_INSTANCE_URL = "http://memos.home.arpa";
          };
        };
      };
    };
  };
}
