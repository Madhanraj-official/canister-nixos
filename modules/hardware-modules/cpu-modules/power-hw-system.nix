{...}: {
  flake.nixosModules."power-hw-system" = {lib, ...}: {
    # ================================================================
    # POWER MANAGEMENT (DESKTOP PROFILE)
    # ================================================================

    powerManagement = {
      enable = lib.mkDefault true;

      # Balanced default; Power Profiles Daemon can switch at runtime.
      cpuFreqGovernor = lib.mkDefault "schedutil";
    };

    # ================================================================
    # POWER PROFILES / BATTERY STATUS
    # ================================================================

    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    # ================================================================
    # KERNEL POWER TUNING
    # ================================================================

    boot.kernel.sysctl = {
      # Disable the NMI watchdog on desktops to reduce wakeups.
      "kernel.nmi_watchdog" = 0;

      # Restrict unprivileged performance monitoring.
      "kernel.perf_event_paranoid" = 2;
    };
  };
}
