{...}: {
  flake.nixosModules."scanner-hw-system" = {pkgs, ...}: {
    # ================================================================
    # SCANNING
    # ================================================================

    hardware.sane = {
      enable = true;

      # Driverless eSCL / WSD scanning.
      extraBackends = [pkgs.sane-airscan];
    };

    environment.systemPackages = with pkgs; [
      sane-airscan
      simple-scan
    ];
  };
}
