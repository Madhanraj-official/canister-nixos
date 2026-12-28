{...}: {
  flake.nixosModules."systemd-boot-boot-system" = {...}: {
    # ================================================================
    # BOOTLOADER — SYSTEMD-BOOT / UEFI
    # ================================================================

    boot.loader = {
      systemd-boot = {
        enable = true;

        # Keep only the last 10 generations in the boot menu.
        configurationLimit = 10;
      };

      # UEFI systems may write the boot entry to NVRAM.
      efi.canTouchEfiVariables = true;
      efi.efiSysMountPoint = "/boot";

      # Boot menu timeout (seconds).
      timeout = 5;
    };
  };
}
