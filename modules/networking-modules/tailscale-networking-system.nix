{...}: {
  flake.nixosModules."tailscale-networking-system" = {...}: {
    # ================================================================
    # TAILSCALE
    # ================================================================

    services.tailscale = {
      enable = true;
      openFirewall = true;

      # Client-only: do not advertise routes or exit nodes.
      useRoutingFeatures = "client";
    };

    # ================================================================
    # FIREWALL
    # ================================================================

    networking.firewall = {
      # Tailscale needs loose reverse-path filtering for subnet/exit
      # node traffic.
      checkReversePath = "loose";

      # The tailnet interface is fully trusted.
      trustedInterfaces = ["tailscale0"];
    };
  };
}
