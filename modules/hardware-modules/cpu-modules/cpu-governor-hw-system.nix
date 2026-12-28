{...}: {
  flake.nixosModules."cpu-governor-hw-system" = {lib, ...}: {
    # ================================================================
    # CPU FREQUENCY GOVERNOR
    # ================================================================

    # `schedutil` is the modern scheduler-driven governor and works
    # well for both AMD P-State and Intel P-State.
    powerManagement.cpuFreqGovernor = lib.mkDefault "schedutil";

    # Kernel-level default so the governor is correct before userspace.
    boot.kernelParams = [
      "cpufreq.default_governor=schedutil"
    ];
  };
}
