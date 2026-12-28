{...}: {
  flake.nixosModules."apple-silicon-hw-system" = {lib, ...}: {
    # ================================================================
    # PLATFORM
    # ================================================================

    nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";

    # ================================================================
    # FIRMWARE
    # ================================================================

    hardware.enableRedistributableFirmware = lib.mkDefault true;

    # ================================================================
    # BOOT
    # ================================================================

    boot = {
      initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "usbhid"
        "usb_storage"
      ];

      kernelParams = [
        "console=tty0"
      ];
    };
  };
}
