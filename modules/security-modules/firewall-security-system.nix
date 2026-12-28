{...}: {
  flake.nixosModules."firewall-security-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # NETFILTER BACKEND
    # ================================================================

    networking.nftables.enable = true;

    # ================================================================
    # FIREWALL
    # ================================================================

    networking.firewall = {
      enable = true;

      # Respond to ICMP echo requests (needed for LAN discovery / ping).
      allowPing = true;

      # Loose reverse-path filtering works with multiple uplinks / bridges.
      # Other modules may override this for VPN routing.
      checkReversePath = lib.mkDefault "loose";

      # Log refused traffic for debugging.
      logRefusedConnections = true;
      logRefusedPackets = false;
      logRefusedUnicastsOnly = true;

      # Drop instead of reject: quieter for scans, harder to fingerprint.
      rejectPackets = false;

      # Trust loopback and container/virtual bridges.
      trustedInterfaces = [
        "lo"
        "docker0"
        "podman0"
        "virbr0"
        "virbr1"
      ];

      # --------------------------------------------------------------
      # PORTS
      # --------------------------------------------------------------

      # KDE Connect.
      allowedTCPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];

      allowedUDPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];

      allowedTCPPorts = [53317];
      allowedUDPPorts = [53317];
    };

    # ================================================================
    # FIREWALL SERVICE HARDENING
    # ================================================================

    systemd.services.firewall.serviceConfig = {
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
      PrivateDevices = true;
      NoNewPrivileges = true;
      CapabilityBoundingSet = ["CAP_NET_ADMIN" "CAP_NET_RAW"];
    };

    # ================================================================
    # DIAGNOSTICS
    # ================================================================

    environment.systemPackages = with pkgs; [
      nftables
      iptables
      conntrack-tools
      tcpdump
      nmap
    ];
  };
}
