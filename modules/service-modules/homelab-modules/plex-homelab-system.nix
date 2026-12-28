{...}: {
  flake.nixosModules."plex-homelab-system" = {...}: {
    # ================================================================
    # PLEX MEDIA SERVER
    # ================================================================

    services.plex = {
      enable = true;

      # Keep the media server local; expose it through a proxy/VPN.
      openFirewall = false;

      # Extra plugin bundles can be added declaratively here.
      extraPlugins = [];
    };
  };
}
