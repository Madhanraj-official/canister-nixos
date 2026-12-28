{...}: {
  flake.nixosModules."security-tools-security-system" = {pkgs, ...}: {
    # ================================================================
    # SECURITY TOOLS
    # ================================================================

    environment.systemPackages = with pkgs; [
      lynis
      clamav
      firejail
      gnupg
      openssl
      age
      sops
      yubikey-manager
    ];
  };
}
