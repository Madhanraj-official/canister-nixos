{...}: {
  flake.nixosModules."polkit-security-system" = {pkgs, ...}: {
    # ================================================================
    # POLKIT
    # ================================================================

    security.polkit = {
      enable = true;

      # Members of wheel may authenticate for privileged actions.
      adminIdentities = ["unix-group:wheel"];

      # Keep the agent authorization for the whole session.
      extraConfig = ''
        polkit.addRule(function(action, subject) {
          if (subject.isInGroup("wheel")) {
            return polkit.Result.AUTH_ADMIN_KEEP;
          }
        });
      '';
    };

    # ================================================================
    # AGENTS
    # ================================================================

    environment.systemPackages = with pkgs; [
      polkit
      polkit_gnome
      kdePackages.polkit-kde-agent-1
    ];
  };
}
