{...}: {
  flake.nixosModules."printer-hw-system" = {pkgs, ...}: {
    # ================================================================
    # PRINTING
    # ================================================================

    services.printing = {
      enable = true;
      browsing = true;

      drivers = with pkgs; [
        gutenprint
        hplip
        brlaser
      ];
    };

    environment.systemPackages = with pkgs; [
      system-config-printer
    ];
  };
}
