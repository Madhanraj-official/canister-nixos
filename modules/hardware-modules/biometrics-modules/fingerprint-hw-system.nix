{...}: {
  flake.nixosModules."fingerprint-hw-system" = {pkgs, ...}: {
    # ================================================================
    # FINGERPRINT READER
    # ================================================================

    services.fprintd = {
      enable = true;

      # ThinkPad touch-style reader support.
      tod.enable = false;
    };

    # Prompt for a fingerprint in addition to the password.
    security.pam.services.login.fprintAuth = true;
    security.pam.services.sddm.fprintAuth = true;
    security.pam.services.sudo.fprintAuth = true;

    environment.systemPackages = with pkgs; [
      fprintd
      libfprint
    ];
  };
}
