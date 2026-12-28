{...}: {
  flake.nixosModules."system-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # SYSTEM / RESOURCE MONITORING TUI
      # ================================================================

      bandwhich # Network usage monitor
      bottom # System monitor
      btop # System monitor
      glances # System monitoring tool
      gdu # Disk usage analyzer
      htop # Process monitor
      iftop # Network bandwidth monitor
      iotop # Disk I/O monitor
      # kmon # Kernel monitor
      ncdu # Disk usage analyzer
      nethogs # Per-process network usage
      nload # Network traffic monitor
      nmon # Performance monitor
      nvtop # GPU monitor
      zenith # System monitor
    ];
  };
}
