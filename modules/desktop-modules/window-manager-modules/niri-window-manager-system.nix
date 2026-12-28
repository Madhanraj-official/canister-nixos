{...}: {
  flake.nixosModules."niri-window-manager-system" = {pkgs, ...}: {
    # ================================================================
    # NIRI
    # ================================================================

    programs.niri.enable = true;

    environment.systemPackages = with pkgs; [
      niri
      xwayland-satellite
    ];

    # ================================================================
    # PORTALS
    # ================================================================

    xdg.portal.config.niri.default = ["gnome" "gtk"];
  };
}
