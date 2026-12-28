{...}: {
  flake.nixosModules."tmp-boot-system" = {...}: {
    # ================================================================
    # TEMP / STORAGE
    # ================================================================

    boot.tmp.cleanOnBoot = true;
    boot.tmp.useTmpfs = false;
  };
}
