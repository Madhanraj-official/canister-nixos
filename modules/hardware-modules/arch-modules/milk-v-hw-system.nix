{...}: {
  flake.nixosModules."milk-v-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # PLATFORM — RISC-V
    # ================================================================

    nixpkgs.hostPlatform = lib.mkDefault "riscv64-linux";

    hardware.enableRedistributableFirmware = lib.mkDefault true;

    # ================================================================
    # BOOT / SERIAL CONSOLE
    # ================================================================

    boot = {
      kernelParams = [
        "console=ttyS0,115200"
        "earlycon"
      ];

      initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "usbhid"
        "usb_storage"
        "sd_mod"
      ];
    };

    # ================================================================
    # DIAGNOSTICS
    # ================================================================

    environment.systemPackages = with pkgs; [
      pciutils
      usbutils
      util-linux
    ];
  };
}
