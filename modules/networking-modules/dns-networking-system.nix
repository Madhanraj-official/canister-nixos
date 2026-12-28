{...}: {
  flake.nixosModules."dns-networking-system" = {...}: {
    # ================================================================
    # DNS RESOLUTION
    # ================================================================

    services.resolved = {
      enable = true;

      settings.Resolve = {
        # Use DNSSEC when the upstream supports it, otherwise degrade.
        DNSSEC = "allow-downgrade";

        # Upgrade to DNS-over-TLS when the upstream supports it.
        DNSOverTLS = "opportunistic";

        FallbackDNS = [
          "1.1.1.1"
          "9.9.9.9"
          "2606:4700:4700::1111"
        ];
      };
    };

    # Let NetworkManager hand DNS to systemd-resolved instead of
    # overwriting /etc/resolv.conf itself.
    networking.networkmanager.dns = "systemd-resolved";

    # IPv6 privacy and reverse-path sysctls live in
    # `modules/kernal-modules/base-kernal-system`.
  };
}
