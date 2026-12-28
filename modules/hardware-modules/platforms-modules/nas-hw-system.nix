{...}: {
  flake.nixosModules."nas-hw-system" = {pkgs, ...}: {
    # ================================================================
    # NAS / STORAGE SERVER PLATFORM
    # ================================================================

    # SMART monitoring with desktop notifications.
    services.smartd = {
      enable = true;

      notifications.wall.enable = true;
    };

    # Software RAID / device mapper.
    boot.kernelModules = [
      "raid0"
      "raid1"
      "raid10"
      "dm-raid"
      "md_mod"
    ];

    environment.systemPackages = with pkgs; [
      smartmontools
      hdparm
    ];
  };
}
