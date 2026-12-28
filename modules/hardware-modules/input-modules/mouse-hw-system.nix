{...}: {
  flake.nixosModules."mouse-hw-system" = {pkgs, ...}: {
    # ================================================================
    # LIBINPUT — MOUSE
    # ================================================================

    services.libinput = {
      enable = true;

      mouse = {
        accelProfile = "flat";
        accelSpeed = "1";
        naturalScrolling = false;
        scrollMethod = "button";
        scrollButton = 2;
      };
    };

    # ================================================================
    # HARDWARE-SPECIFIC MICE
    # ================================================================

    # Logitech HID++ / Unifying receivers.
    boot.kernelModules = [
      "hid_logitech_hidpp"
      "hid_logitech_dj"
    ];

    # Logitech device configuration (DPI, buttons, battery).
    services.ratbagd.enable = true;

    environment.systemPackages = with pkgs; [
      # solaar
      libratbag
      piper
    ];
  };
}
