{...}: {
  flake.nixosModules."mitigations-hw-system" = {...}: {
    # ================================================================
    # CPU VULNERABILITY MITIGATIONS
    # ================================================================

    # Keep all kernel mitigations enabled (do not trade security for
    # performance). `auto` selects the vendor-recommended defaults.
    boot.kernelParams = [
      "mitigations=auto"
      "spec_store_bypass_disable=auto"
      "tsx=off"
      "l1tf=flush"
    ];
  };
}
