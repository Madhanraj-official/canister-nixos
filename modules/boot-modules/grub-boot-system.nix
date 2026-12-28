{...}: {
  flake.nixosModules."grub-boot-system" = {pkgs, ...}: {
    # ================================================================
    # BOOTLOADER — GRUB / UEFI
    # ================================================================

    boot.loader = {
      systemd-boot.enable = false;

      grub = {
        enable = true;
        device = "nodev";

        # UEFI GRUB.
        efiSupport = true;

        # Install GRUB to the fallback/removable EFI path.
        # Useful for portable USB/NVMe installations.
        efiInstallAsRemovable = true;
        theme = pkgs.callPackage ../../packages/grub-theme/_cyberpunk-grub-theme.nix {};

        # Keep only the last 10 generations in the boot menu.
        configurationLimit = 10;
      };

      # Boot menu timeout (seconds).
      timeout = 5;

      # Do not modify motherboard UEFI NVRAM entries.
      efi = {
        canTouchEfiVariables = false;
        efiSysMountPoint = "/boot/efi";
      };
    };
  };
}
