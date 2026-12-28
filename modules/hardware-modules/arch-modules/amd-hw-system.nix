{...}: {
  flake.nixosModules."amd-hw-system" = {lib,pkgs, ...}: {
    # ================================================================
    # CPU
    # ================================================================

    hardware.cpu.amd.updateMicrocode = lib.mkDefault true;

    # AMD SEV (secure encrypted virtualization) is opt-in.
    hardware.cpu.amd.sev.enable = lib.mkDefault false;
    hardware.cpu.amd.sevGuest.enable = lib.mkDefault false;

    # ================================================================
    # POWER / FREQUENCY
    # ================================================================

    powerManagement.cpuFreqGovernor = lib.mkDefault "schedutil";

    # ================================================================
    # KERNEL
    # ================================================================

    boot.kernelModules = [
      # AMD virtualization
      "kvm-amd"

      # AMD P-State driver
      "amd_pstate"

      # CPU temperature sensor
      "k10temp"
    ];

    boot.kernelParams = [
      "amd_pstate=active"
      "amd_iommu=on"
    ];

    # ================================================================
    # DIAGNOSTICS
    # ================================================================

    environment.systemPackages = with pkgs; [
      lm_sensors
    ];
  };
}
