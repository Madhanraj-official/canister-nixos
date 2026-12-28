{...}: {
  flake.nixosModules."fail2ban-security-system" = {lib, ...}: {
    # ================================================================
    # INTRUSION PREVENTION
    # ================================================================

    services.fail2ban = {
      enable = true;

      # Role-specific modules (for example `fail2ban-server-system`) may
      # tighten these thresholds.
      maxretry = lib.mkDefault 5;
      bantime = lib.mkDefault "1h";
      bantime-increment.enable = true;

      ignoreIP = [
        "127.0.0.1/8"
        "::1"
      ];
    };
  };
}
