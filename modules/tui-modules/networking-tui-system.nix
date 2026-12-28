{...}: {
  flake.nixosModules."networking-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # NETWORK / SYSTEM MONITORING TUI
      # ================================================================

      bluetuith # Bluetooth manager
      gping # Ping monitor
      impala # Wi-Fi manager
      networkmanager # NetworkManager TUI
      procs # Process viewer
      sniffnet # Network monitor
      termshark # Packet analysis TUI
      trippy # Network diagnostics
      wavemon # Wireless monitor
      wiremix # PipeWire audio manager
    ];
  };
}
