{...}: {
  flake.nixosModules."fefet-user-system" = {pkgs, ...}: {
    # ================================================================
    # SYSTEM ACCOUNT
    # ================================================================

    users.users."fefet" = {
      isNormalUser = true;
      description = "Fefet (NAS)";

      extraGroups = [
        "wheel"
        "networkmanager"
        "video"
        "storage"
        "docker"
        "dialout"
        "plugdev"
      ];

      shell = pkgs.zsh;

      # Temporary initial password: "changeme". Change after first login.
      initialHashedPassword = "$6$nwVRZQ/IZBa8LyzU$nmXuHWAAHwQ8DX4paE/Q3LUvoo4vOJhVk0yFLnQ8dTF80Fku6NldX5mbifE15p8Ys0GDSj0alcqD2QW9pY29H0";
    };
  };
}
