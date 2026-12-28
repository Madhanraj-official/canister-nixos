{...}: {
  flake.nixosModules."readon-hw-system" = {pkgs, ...}: {
    # ================================================================
    # AMD RADEON / RDNA GRAPHICS
    # ================================================================

    hardware.graphics = {
      enable = true;
      enable32Bit = true;

      extraPackages = with pkgs; [
        # Mesa / OpenGL
        mesa
        libva
        libva-vdpau-driver
        libvdpau-va-gl

        # AMD ROCm / OpenCL
        rocmPackages.clr.icd
        rocmPackages.hsakmt
        rocmPackages.rocm-runtime
        rocmPackages.rocminfo
        rocmPackages.rocm-smi

        # Vulkan
        vulkan-loader
        vulkan-validation-layers

        # OpenCL
        khronos-ocl-icd-loader
      ];

      extraPackages32 = with pkgs; [
        driversi686Linux.mesa
      ];
    };

    boot.initrd.kernelModules = [
      "amdgpu"
    ];

    environment.sessionVariables = {
      # Mesa uses the AMD Vulkan implementation.
      AMD_VULKAN_ICD = "RADV";

      # Enable Mesa VA-API.
      LIBVA_DRIVER_NAME = "radeonsi";
    };

    # ================================================================
    # GPU DIAGNOSTICS / MONITORING
    # ================================================================

    environment.systemPackages = with pkgs; [
      mesa-demos
      vulkan-tools
      clinfo
      libva-utils
      radeontop
    ];
  };
}
