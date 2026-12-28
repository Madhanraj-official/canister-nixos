{inputs, ...}: {
  flake.nixosModules."lanzaboote-boot-system" = {pkgs, ...}: {
    imports = [inputs.lanzaboote.nixosModules.lanzaboote];

    # ================================================================
    # BOOTLOADER — LANZABOOTE / SECURE BOOT
    # ================================================================

    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      efi.efiSysMountPoint = "/boot";
      timeout = 5;
    };

    boot.lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    environment.systemPackages = [pkgs.sbctl];
  };
}
