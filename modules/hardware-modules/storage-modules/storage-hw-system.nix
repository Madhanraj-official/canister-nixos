{...}: {
  flake.nixosModules."storage-hw-system" = {pkgs, ...}: {
    # ================================================================
    # STORAGE — BOOT / FILESYSTEM SUPPORT
    # ================================================================

    boot.initrd.availableKernelModules = [
      # SATA / NVMe
      "ahci"
      "nvme"
      "sd_mod"

      # USB storage
      "usb_storage"
      "uas"

      # Filesystems
      "vfat"
      "ext4"
      "btrfs"
      "xfs"
    ];

    boot.supportedFilesystems = [
      "btrfs"
      "ext4"
      "vfat"
      "xfs"
      "ntfs"
    ];

    boot.kernelModules = [
      "ntfs3"
      "fuse"
      "loop"

      # Device mapper / software RAID / LUKS
      "dm-crypt"
      "dm-raid"
      "md_mod"
    ];

    # ================================================================
    # STORAGE SERVICES
    # ================================================================

    services.fstrim.enable = true;
    services.udisks2.enable = true;

    environment.systemPackages = with pkgs; [
      kmod
      e2fsprogs
      btrfs-progs
      xfsprogs
      ntfs3g
    ];
  };
}
