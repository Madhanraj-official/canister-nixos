{...}: {
  flake.nixosModules."ethernet-hw-system" = {pkgs, ...}: {
    # ================================================================
    # ETHERNET
    # ================================================================

    boot.kernelModules = [
      "e1000e"
      "igc"
      "r8169"
    ];

    # Use a stable, hashed MAC address per connection.
    networking.networkmanager.ethernet.macAddress = "stable";

    environment.systemPackages = with pkgs; [
      ethtool
    ];
  };
}
