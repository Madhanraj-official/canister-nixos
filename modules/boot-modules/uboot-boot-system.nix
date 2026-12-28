{...}: {
  flake.nixosModules."uboot-boot-system" = {...}: {
    # ================================================================
    # BOOTLOADER — U-BOOT / EXTLINUX
    # ================================================================

    boot.loader.generic-extlinux-compatible = {
      enable = true;

      # Keep only the last 10 generations in the boot menu.
      configurationLimit = 10;
    };

    # U-Boot reads the boot menu from the firmware-provided device.
    boot.loader.timeout = 5;
  };
}
