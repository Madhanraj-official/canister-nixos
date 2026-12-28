{...}: {
  flake.nixosModules."greetd-login-manager-system" = {pkgs, ...}: {
    # ================================================================
    # GREETD + TUIGREET
    # ================================================================

    services.greetd = {
      enable = true;

      settings.default_session.command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd Hyprland";
    };

    # A login manager owns the session choice; compositor modules only
    # provide mkDefault values.
    services.displayManager.defaultSession = "hyprland";
  };
}
