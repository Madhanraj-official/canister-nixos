{...}: {
  flake.nixosModules."battery-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # BATTERY / TLP (LAPTOP PROFILE)
    # ================================================================

    # TLP owns power management on this machine, so the desktop profile's
    # power-profiles-daemon must be turned off to avoid a conflicting daemon.
    services.power-profiles-daemon.enable = lib.mkForce false;

    services.tlp = {
      enable = true;

      settings = {
        # CPU scaling / energy policy.
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

        PLATFORM_PROFILE_ON_AC = "performance";
        PLATFORM_PROFILE_ON_BAT = "low-power";

        # Wi-Fi power saving only on battery.
        WIFI_PWR_ON_AC = "off";
        WIFI_PWR_ON_BAT = "on";

        # Suspend unused USB devices.
        USB_AUTOSUSPEND = 1;
      };
    };

    services.upower.enable = true;

    environment.systemPackages = with pkgs; [
      tlp
    ];
  };
}
