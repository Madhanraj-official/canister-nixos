{...}: {
  flake.nixosModules."desktop-service-system" = {...}: {
    # ================================================================
    # DESKTOP INTEGRATION
    # ================================================================

    services.gvfs.enable = true;
    services.tumbler.enable = true;
  };
}
