{...}: {
  flake.nixosModules."headless-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # HEADLESS / NO GPU
    # ================================================================

    # Do not pull in the full graphics stack on servers.
    hardware.graphics.enable = lib.mkDefault false;

    # Keep boot using the simple framebuffer / serial console.
    boot.kernelParams = [
      "nomodeset"
    ];

    environment.systemPackages = with pkgs; [
      mesa
      pciutils
    ];
  };
}
