{...}: {
  flake.nixosModules."thermal-hw-system" = {
    config,
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # THERMAL MANAGEMENT
    # ================================================================

    # Spread IRQs across CPUs.
    services.irqbalance.enable = true;

    # Intel-only thermal daemon; enable it when the Intel CPU module
    # is active.
    services.thermald.enable =
      lib.mkIf config.hardware.cpu.intel.updateMicrocode true;

    # CPU temperature drivers (only the matching one binds).
    boot.kernelModules = [
      "coretemp"
      "k10temp"
    ];

    environment.systemPackages = with pkgs; [
      lm_sensors
      thermald
    ];
  };
}
