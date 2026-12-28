{...}: {
  flake.nixosModules."intel-hw-system" = {lib,pkgs, ...}: {
    # ================================================================
    # CPU
    # ================================================================

    hardware.cpu.intel.updateMicrocode = lib.mkDefault true;

    # ================================================================
    # POWER / FREQUENCY
    # ================================================================

    powerManagement.cpuFreqGovernor = lib.mkDefault "schedutil";

    # ================================================================
    # KERNEL
    # ================================================================

    boot.kernelModules = [
      # Intel virtualization
      "kvm-intel"

      # CPU temperature sensor
      "coretemp"
    ];

    boot.kernelParams = [
      "intel_pstate=active"
      "intel_iommu=on"
    ];

    # ================================================================
    # DIAGNOSTICS
    # ================================================================

    environment.systemPackages = with pkgs; [
      lm_sensors
    ];
  };
}
