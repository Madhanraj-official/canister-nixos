{...}: {
  flake.nixosModules."raspberry-pi-hw-system" = {lib, ...}: {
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
        "xhci_pci"
        "usbhid"
        "usb_storage"
        "sdhci"
        "sdhci_iproc"
        "nvme"
      ];

      # Serial console on the GPIO header.
      kernelParams = [
        "console=ttyAMA0,115200"
      ];
    };
  };
}
