{...}: {
  flake.nixosModules."kde-window-manager-system" = {pkgs, ...}: {
    # ================================================================
    # KDE PLASMA 6
    # ================================================================

    services.desktopManager.plasma6.enable = true;

    # ================================================================
    # KDE APPLICATIONS
    # ================================================================

    environment.systemPackages = with pkgs; [
      kdePackages.dolphin
      kdePackages.kate
      kdePackages.ark
      kdePackages.gwenview
      kdePackages.spectacle
      kdePackages.kcalc
    ];

    # Phone integration.
    programs.kdeconnect.enable = true;
  };
}
