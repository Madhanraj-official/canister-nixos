{self, ...}: {
  flake.nixosModules."sysadmin-user-system" = {pkgs, ...}: {
    # ================================================================
    # SERVER ROOT / SYSADMIN ACCOUNT
    # ================================================================

    users.users."sysadmin" = {
      isNormalUser = true;
      description = "Server administrator (root-equivalent)";

      extraGroups = [
        "wheel"
        "networkmanager"
        "storage"
        "kvm"
        "libvirtd"
        "docker"
        "dialout"
        "plugdev"
      ];

      shell = pkgs.zsh;

      # Temporary initial password: "changeme". Change after first login.
      initialHashedPassword = "$6$nwVRZQ/IZBa8LyzU$nmXuHWAAHwQ8DX4paE/Q3LUvoo4vOJhVk0yFLnQ8dTF80Fku6NldX5mbifE15p8Ys0GDSj0alcqD2QW9pY29H0";
    };

    # ================================================================
    # HOME MANAGER
    # ================================================================

    home-manager.users."sysadmin" = {
      imports = [
        self.homeModules."admin-profile-realm"
      ];

      home = {
        stateVersion = "26.05";
        username = "sysadmin";
        homeDirectory = "/home/sysadmin";
      };

      programs.home-manager.enable = true;
    };
  };
}
