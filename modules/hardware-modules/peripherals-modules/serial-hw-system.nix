{...}: {
  flake.nixosModules."serial-hw-system" = {pkgs, ...}: {
    # ================================================================
    # SERIAL / USB-SERIAL ADAPTERS
    # ================================================================

    boot.kernelModules = [
      "ftdi_sio"
      "ch341"
      "cp210x"
      "pl2303"
    ];

    users.groups.dialout = {};

    environment.systemPackages = with pkgs; [
      picocom
      minicom
    ];
  };
}
