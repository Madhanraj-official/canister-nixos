{...}: {
  flake.nixosModules."tablet-hw-system" = {...}: {
    # ================================================================
    # GRAPHICS TABLETS
    # ================================================================

    # Userspace driver with per-device configuration.
    hardware.opentabletdriver.enable = true;

    # Virtual input device for pressure / button remapping.
    hardware.uinput.enable = true;
  };
}
