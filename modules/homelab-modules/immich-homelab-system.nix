{ ...}: {
  flake.nixosModules."immich-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.immich = {
      id = 11;
      ports = [2283];

      runtime.native.configuration = {...}: {
        # ============================================================
        # IMMICH (PHOTO AND VIDEO BACKUP)
        # ============================================================

        services.immich = {
          enable = true;

          # The host-side Caddy reaches Immich over the container veth.
          host = "0.0.0.0";
          port = 2283;

          mediaLocation = "/var/lib/immich";

          # Machine learning stays enabled; drop this on low-RAM hosts.
          machine-learning.enable = true;

          settings = {
            server.externalDomain = "http://photos.home.arpa";
            newVersionCheck.enabled = false;
          };
        };
      };
    };
  };
}
