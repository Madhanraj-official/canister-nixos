{...}: {
  flake.nixosModules."base-user-system" = {
    pkgs,
    config,
    ...
  }: {
    # ================================================================
    # GROUPS
    # ================================================================

    users.groups = {
      scanner = {};
      lp = {};
      dialout = {};
      plugdev = {};
      uinput = {};
      bluetooth = {};
      storage = {};
    };

    # ================================================================
    # DEFAULT USER SETTINGS
    # ================================================================

    # Allow users to set/replace their temporary initial password.
    users.mutableUsers = true;
    users.defaultUserShell = pkgs.zsh;

    users.motd = ''
      ──────────────────────────────────────────────────────────────
        NixOS · ${config.networking.hostName}
        Host managed declaratively via flake-parts.
      ──────────────────────────────────────────────────────────────
    '';

    # ================================================================
    # SHELLS
    # ================================================================

    environment.systemPackages = with pkgs; [
      zsh
      xonsh
      bash
    ];

    programs.zsh.enable = true;
  };
}
