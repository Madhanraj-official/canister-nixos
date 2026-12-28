{...}: {
  flake.nixosModules."beszel-agent-homelab-system" = {...}: {
    # ================================================================
    # BESZEL AGENT (HOST METRICS COLLECTOR)
    # ================================================================

    services.beszel.agent = {
      enable = true;

      environment = {
        # The hub runs in a container and connects over the host-side veth.
        HOST = "0.0.0.0";
        PORT = "45876";
      };

      # Keep the agent off the LAN; only the local hub needs it.
      openFirewall = false;

      environmentFile = "/run/secrets/beszel-agent.env";
    };
  };
}
