{...}: {
  flake.nixosModules."madhanraj-official-user-system" = {pkgs, ...}: {
    # ================================================================
    # SYSTEM ACCOUNT
    # ================================================================

    users.users."madhanraj-official" = {
      isNormalUser = true;
      description = "Madhan Raj (dev)";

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
        "scanner"
        "lp"
        "bluetooth"
        "dialout"
        "plugdev"
        "uinput"
      ];

      shell = pkgs.zsh;
      hashedPassword = "$6$32N8UMobCCoedpR9$CLQNsW6W.pAUL44TzycnsophMYMJeoSrk6gxRfTWtKvjOlqy8llHajO6JjPe5ARul3atF8Wu5kmzPFnTo4w9H1";
    };
  };
}
