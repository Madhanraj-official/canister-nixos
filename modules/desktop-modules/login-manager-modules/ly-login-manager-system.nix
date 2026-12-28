{...}: {
  flake.nixosModules."ly-login-manager-system" = {...}: {
    # ================================================================
    # LY
    # ================================================================

    services.displayManager = {
      # A login manager owns the session choice; compositor modules only
      # provide mkDefault values.
      defaultSession = "hyprland";

      ly = {
        enable = true;

        # Ly accepts flat key/value settings.
        settings = {
          animation = "matrix";
          clear_password = true;
          initial_info = true;
        };
      };
    };
  };
}
