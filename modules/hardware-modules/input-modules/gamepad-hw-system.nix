{...}: {
  flake.nixosModules."gamepad-hw-system" = {...}: {
    # ================================================================
    # GAMEPADS / CONTROLLERS
    # ================================================================

    # Steam controller / Xbox / DualSense udev rules and modules.
    hardware.steam-hardware.enable = true;
    hardware.uinput.enable = true;

    boot.kernelModules = [
      "joydev"
      "uinput"
      "hid_generic"
      "xpad"
      "hid_playstation"
    ];
  };
}
