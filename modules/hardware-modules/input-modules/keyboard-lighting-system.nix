{...}: {
  flake.nixosModules."keyboard-lighting-system" = {pkgs, ...}: {
    # ================================================================
    # KEYBOARD LIGHTING
    # ================================================================

    # Grant the active seat access to keyboard backlight LEDs without
    # requiring the user to run a root daemon.
    services.udev.extraRules = ''
      SUBSYSTEM=="leds", KERNEL=="*kbd_backlight*", TAG+="uaccess"
    '';

    environment.systemPackages = with pkgs; [
      brightnessctl
      openrgb
    ];
  };
}
