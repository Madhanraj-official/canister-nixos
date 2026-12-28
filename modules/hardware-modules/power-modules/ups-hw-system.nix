{...}: {
  flake.nixosModules."ups-hw-system" = {pkgs, ...}: {
    # ================================================================
    # UPS (USB / SERIAL)
    # ================================================================

    # Ship NUT's udev rules so USB UPS devices are accessible.
    services.udev.packages = [pkgs.nut];

    users.groups.nut = {};

    environment.systemPackages = with pkgs; [
      nut
      apcupsd
    ];
  };
}
