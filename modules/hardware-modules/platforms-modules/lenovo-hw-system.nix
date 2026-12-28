{...}: {
  flake.nixosModules."lenovo-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # LENOVO / THINKPAD PLATFORM
    # ================================================================

    # TrackPoint tuning (applied only when the device is present).
    hardware.trackpoint = {
      enable = true;
      sensitivity = 200;
      speed = 100;
      inertia = 6;
    };

    # thinkfan needs a machine-specific sensor/fan configuration, so it
    # is installed but left opt-in.
    services.thinkfan.enable = lib.mkDefault false;

    environment.systemPackages = with pkgs; [
      thinkfan
    ];
  };
}
