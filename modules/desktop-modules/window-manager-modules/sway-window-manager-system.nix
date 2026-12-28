{...}: {
  flake.nixosModules."sway-window-manager-system" = {pkgs, ...}: {
    # ================================================================
    # SWAY
    # ================================================================

    environment.systemPackages = with pkgs; [
      sway
      swaylock
      swayidle
      swaybg
    ];

    # ================================================================
    # PORTALS
    # ================================================================

    xdg.portal.config.sway.default = ["gtk"];
  };
}
