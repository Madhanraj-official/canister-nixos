{...}: {
  flake.nixosModules."wifi-hw-system" = {pkgs, ...}: {
    # ================================================================
    # WI-FI
    # ================================================================

    boot.kernelModules = [
      "iwlwifi"
      "iwlmvm"
      "ath11k"
      "ath12k"
      "rtw89"
    ];

    networking.networkmanager.wifi = {
      # Disable Wi-Fi power saving for lower latency / better throughput.
      powersave = false;

      # Randomize scan MACs while keeping a stable connection MAC.
      scanRandMacAddress = true;
      macAddress = "stable";
    };

    environment.systemPackages = with pkgs; [
      iw
      wirelesstools
    ];
  };
}
