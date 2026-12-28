{self, ...}: {
  flake.nixosModules."root-user-system" = {pkgs, ...}: {
    # ================================================================
    # SYSTEM ACCOUNT
    # ================================================================

    users.users.root = {
      shell = pkgs.zsh;
      hashedPassword = "$6$8BPdX85acZwe2arF$cC7p1XD7EHoMKYXYynWd/dBHn7Wlhrf4fpKJvVP8flqNabDkmLtOpN5nAxaVSC9nrK/XQ6hgYivZYPOpatLa8/";
    };

    # ================================================================
    # HOME MANAGER
    # ================================================================

    home-manager.users.root = {
      imports = [
        self.homeModules."root-profile-realm"
      ];

      home = {
        stateVersion = "26.11";
        username = "root";
        homeDirectory = "/root";
      };

      programs.home-manager.enable = true;
    };
  };
}
