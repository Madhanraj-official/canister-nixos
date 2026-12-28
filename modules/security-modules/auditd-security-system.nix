{...}: {
  flake.nixosModules."auditd-security-system" = {...}: {
    # ================================================================
    # KERNEL AUDIT
    # ================================================================

    security.auditd.enable = true;
  };
}
