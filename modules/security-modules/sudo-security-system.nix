{...}: {
  flake.nixosModules."sudo-security-system" = {...}: {
    # ================================================================
    # SUDO
    # ================================================================

    security.sudo = {
      enable = true;
      wheelNeedsPassword = true;

      # Only wheel may invoke sudo.
      execWheelOnly = true;
    };
  };
}
