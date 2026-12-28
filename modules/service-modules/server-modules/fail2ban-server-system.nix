{...}: {
  flake.nixosModules."fail2ban-server-system" = {...}: {
    # ================================================================
    # FAIL2BAN
    # ================================================================

    services.fail2ban = {
      enable = true;

      maxretry = 3;
      bantime = "1h";

      bantime-increment = {
        enable = true;
        multipliers = "1 2 4 8 16 32 64";
        maxtime = "48h";
        overalljails = true;
      };

      ignoreIP = [
        "127.0.0.1/8"
        "::1"
      ];

      jails = {
        sshd.settings = {
          maxretry = 3;
          findtime = 600;
          bantime = 3600;
        };

        dovecot.settings = {
          filter = "dovecot[mode=aggressive]";
          maxretry = 3;
        };
      };
    };
  };
}
