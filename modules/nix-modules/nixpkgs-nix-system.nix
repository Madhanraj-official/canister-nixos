{...}: {
  flake.nixosModules."nixpkgs-nix-system" = {...}: {
    # ================================================================
    # NIXPKGS
    # ================================================================

    nixpkgs.config = {
      allowUnfree = true;
      allowUnfreePredicate = _: true;
      android_sdk.accept_license = true;

      permittedInsecurePackages = [
        "olm-3.2.16"
        "ladybird-0-unstable-2026-06-05"
        "clion-2026.2.4.1"
        "rider-2026.2.4"
         "pnpm-11.27.0"
      ];

      problems.handlers = {
        sublimetext4.broken = "warn";
        posthog.broken = "warn";
        libguestfs.broken = "warn";
        fabric.broken = "warn";
        kilo.broken = "warn";
      };
    };
  };
}
