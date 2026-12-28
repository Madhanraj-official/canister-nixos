{...}: {
  flake.nixosModules."gustrue-official-user-system" = {pkgs, ...}: {
    # ================================================================
    # SYSTEM ACCOUNT
    # ================================================================

    users.users."gustrue-official" = {
      isNormalUser = true;
      description = "Gustrue (gaming)";

      extraGroups = [
        "wheel"
        "networkmanager"
        "audio"
        "video"
        "render"
        "input"
        "storage"
        "adbusers"
        "kvm"
        "libvirtd"
        "docker"
        "bluetooth"
        "dialout"
        "plugdev"
        "uinput"
      ];

      shell = pkgs.zsh;

      # Temporary initial password: "changeme". Change after first login.
      initialHashedPassword = "$6$nwVRZQ/IZBa8LyzU$nmXuHWAAHwQ8DX4paE/Q3LUvoo4vOJhVk0yFLnQ8dTF80Fku6NldX5mbifE15p8Ys0GDSj0alcqD2QW9pY29H0";
    };
  };
}
