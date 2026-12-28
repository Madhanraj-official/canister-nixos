{...}: {
  flake.nixosModules."systemd-base-system" = {...}: {
    # ================================================================
    # SYSTEMD — ADVANCED DEFAULTS
    # ================================================================

    systemd = {
      oomd.enable = true;

      settings.Manager = {
        DefaultTimeoutStartSec = "30s";
        DefaultTimeoutStopSec = "30s";
        DefaultRestartSec = "100ms";
        DefaultLimitNOFILE = 1048576;
        DefaultLimitNPROC = 1048576;
      };

      services.systemd-udevd.serviceConfig = {
        Nice = -10;
        IOSchedulingClass = "realtime";
      };
    };
  };
}
