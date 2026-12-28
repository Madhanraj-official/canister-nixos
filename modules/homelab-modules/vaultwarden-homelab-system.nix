{...}: {
  flake.nixosModules."vaultwarden-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.vaultwarden = {
      id = 12;
      ports = [8222];

      runtime.native.configuration = {...}: {
        # ============================================================
        # VAULTWARDEN (PASSWORD MANAGER)
        # ============================================================

        services.vaultwarden = {
          enable = true;

          dbBackend = "sqlite";
          backupDir = "/var/backup/vaultwarden";

          environmentFile = "/run/secrets/vaultwarden.env";

          config = {
            DOMAIN = "http://vault.home.arpa";

            # The host-side Caddy reaches Vaultwarden over the container veth.
            ROCKET_ADDRESS = "0.0.0.0";
            ROCKET_PORT = 8222;

            SIGNUPS_ALLOWED = false;
            WEB_VAULT_ENABLED = true;
          };
        };
      };
    };
  };
}
