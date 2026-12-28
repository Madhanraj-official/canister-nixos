{...}: {
  flake.nixosModules."gnome-window-manager-system" = {pkgs, ...}: {
    # ================================================================
    # GNOME
    # ================================================================

    services.desktopManager.gnome.enable = true;

    # Core GNOME applications, but no bundled games.
    services.gnome.core-apps.enable = true;
    services.gnome.games.enable = false;

    # ================================================================
    # EXTRAS
    # ================================================================

    environment.systemPackages = with pkgs; [
      gnome-tweaks
      dconf-editor
    ];

    # GNOME Software / firmware integration.
    services.gnome.gnome-software.enable = true;
  };
}
