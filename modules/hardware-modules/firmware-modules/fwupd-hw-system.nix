{...}: {
  flake.nixosModules."fwupd-hw-system" = {pkgs, ...}: {
    # ================================================================
    # FIRMWARE BLOBS
    # ================================================================

    hardware.enableRedistributableFirmware = true;
    hardware.enableAllFirmware = true;

    # ================================================================
    # FIRMWARE UPDATES (LVFS)
    # ================================================================

    services.fwupd = {
      enable = true;
      extraRemotes = ["lvfs" "lvfs-testing"];
    };

    environment.systemPackages = with pkgs; [
      fwupd
      pciutils
    ];
  };
}
