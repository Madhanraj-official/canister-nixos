{...}: {
  flake.nixosModules."asus-tuf-hw-system" = {pkgs, ...}: {
    # ================================================================
    # ASUS / TUF PLATFORM
    # ================================================================

    # ASUS laptop/platform daemon (fan curves, keyboard, battery limit).
    services.asusd.enable = true;

    # dGPU switching on supported ROG/TUF models.
    services.supergfxd.enable = true;

    environment.systemPackages = with pkgs; [
      asusctl
    ];
  };
}
