{...}: {
  flake.nixosModules."nix-gc-nix-system" = {...}: {
    # ================================================================
    # STORE MAINTENANCE
    # ================================================================

    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 60d";
    };

    nix.optimise.automatic = true;
  };
}
