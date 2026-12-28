{ ...}: {
  flake.nixosModules."jellyfin-homelab-system" = {inputs,...}: {
    imports = [inputs.nixda-stack.nixosModules.zones];

    nixda.zones.private.services.jellyfin = {
      id = 13;
      ports = [8096];

      runtime.native.configuration = {...}: {
        # ============================================================
        # JELLYFIN MEDIA SERVER
        # ============================================================

        services.jellyfin = {
          enable = true;

          # The host firewall closes the port; only Caddy reaches the veth.
          openFirewall = false;
        };
      };
    };
  };
}
