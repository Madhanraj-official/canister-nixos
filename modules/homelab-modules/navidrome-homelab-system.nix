{ ...}: {
  flake.nixosModules."navidrome-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.navidrome = {
      id = 14;
      ports = [4533];

      runtime.native.configuration = {...}: {
        # ============================================================
        # NAVIDROME (MUSIC STREAMING)
        # ============================================================

        services.navidrome = {
          enable = true;

          settings = {
            # The host-side Caddy reaches Navidrome over the container veth.
            Address = "0.0.0.0";
            Port = 4533;

            MusicFolder = "/var/lib/navidrome/music";
            DataFolder = "/var/lib/navidrome/data";
            CacheFolder = "/var/lib/navidrome/cache";

            EnableInsightsCollector = false;
          };

          openFirewall = false;
        };
      };
    };
  };
}
