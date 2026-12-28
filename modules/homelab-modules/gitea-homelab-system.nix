{ ...}: {
  flake.nixosModules."gitea-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.gitea = {
      id = 15;
      ports = [3003];

      runtime.native.configuration = {...}: {
        # ============================================================
        # GITEA (GIT HOSTING)
        # ============================================================

        services.gitea = {
          enable = true;

          database.type = "sqlite3";

          settings = {
            server = {
              # The host-side Caddy reaches Gitea over the container veth.
              HTTP_ADDR = "0.0.0.0";
              HTTP_PORT = 3003;

              ROOT_URL = "http://git.home.arpa/";

              # Git over SSH would need its own port; keep clone URLs on HTTP.
              DISABLE_SSH = true;
            };

            service.DISABLE_REGISTRATION = true;

            # Caddy terminates the client connection over plain HTTP.
            session.COOKIE_SECURE = false;

            "cron.update_checker".ENABLED = false;
          };
        };
      };
    };
  };
}
