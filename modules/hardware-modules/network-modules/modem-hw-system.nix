{...}: {
  flake.nixosModules."modem-hw-system" = {pkgs, ...}: {
    # ================================================================
    # MOBILE BROADBAND / WWAN
    # ================================================================

    networking.modemmanager.enable = true;

    users.groups.dialout = {};

    environment.systemPackages = with pkgs; [
      modemmanager
      libqmi
    ];
  };
}
