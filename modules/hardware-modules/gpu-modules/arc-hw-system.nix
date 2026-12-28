{...}: {
  flake.nixosModules."arc-hw-system" = {pkgs, ...}: {
    # ================================================================
    # INTEL ARC / XE GRAPHICS
    # ================================================================

    hardware.graphics = {
      enable = true;

      extraPackages = with pkgs; [
        intel-media-driver
        intel-compute-runtime
        vpl-gpu-rt
      ];
    };

    boot.kernelParams = [
      "i915.enable_guc=3"
    ];

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };

    environment.systemPackages = with pkgs; [
      intel-gpu-tools
      libva-utils
      vulkan-tools
    ];
  };
}
