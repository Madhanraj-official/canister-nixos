{...}: {
  flake.nixosModules."nvidia-hw-system" = {
    config,
    pkgs,
    ...
  }: {
    # ================================================================
    # NVIDIA PROPRIETARY DRIVER
    # ================================================================

    hardware.graphics = {
      enable = true;

      extraPackages = with pkgs; [
        nvidia-vaapi-driver
      ];
    };

    hardware.nvidia = {
      modesetting.enable = true;

      # Runtime power management (Turing and newer).
      powerManagement.enable = true;
      powerManagement.finegrained = false;

      # Use the proprietary kernel module.
      open = false;

      # Install the nvidia-settings GUI.
      nvidiaSettings = true;

      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };

    services.xserver.videoDrivers = ["nvidia"];

    boot.kernelParams = [
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
    ];
  };
}
