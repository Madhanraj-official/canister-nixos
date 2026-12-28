{...}: {
  flake.nixosModules."touchpad-hw-system" = {...}: {
    # ================================================================
    # LIBINPUT — TOUCHPAD
    # ================================================================

    services.libinput = {
      enable = true;

      touchpad = {
        naturalScrolling = true;
        tapping = true;
        tappingButtonMap = "lrm";
        disableWhileTyping = true;

        scrollMethod = "twofinger";
        clickMethod = "clickfinger";
        middleEmulation = true;

        accelProfile = "adaptive";
        accelSpeed = "0.2";

        horizontalScrolling = true;
        leftHanded = false;
      };
    };
  };
}
