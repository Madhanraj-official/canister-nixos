{...}: {
  flake.nixosModules."apparmor-security-system" = {pkgs, ...}: {
    # ================================================================
    # APPARMOR
    # ================================================================

    security.apparmor = {
      enable = true;
      packages = with pkgs; [
        apparmor-profiles
        apparmor-utils
      ];
    };

    # Unprivileged user namespaces stay enabled for Flatpak/bubblewrap.
  };
}
