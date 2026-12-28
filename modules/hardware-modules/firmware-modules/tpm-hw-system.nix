{...}: {
  flake.nixosModules."tpm-hw-system" = {pkgs, ...}: {
    # ================================================================
    # TPM 2.0
    # ================================================================

    security.tpm2 = {
      enable = true;

      # PKCS#11 provider for OpenSSL / SSH / PAM.
      pkcs11.enable = true;

      # Expose the TCTI environment to userspace tools.
      tctiEnvironment.enable = true;

      # Access broker / resource manager daemon.
      abrmd.enable = true;
    };

    environment.systemPackages = with pkgs; [
      tpm2-tools
      tpm2-tss
    ];
  };
}
