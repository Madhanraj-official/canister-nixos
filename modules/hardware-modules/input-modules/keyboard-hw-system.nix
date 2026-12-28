{...}: {
  flake.nixosModules."keyboard-hw-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # KEYBOARD / XKB
    # ================================================================

    services.xserver.xkb = {
      layout = "us";
      variant = "";
      model = "pc105";

      # Normal Caps Lock
      # Right Alt = Compose key
      options = "compose:ralt";
    };

    console.keyMap = "us";

    # Fast keyboard repeat.
    services.xserver.autoRepeatDelay = 150;
    services.xserver.autoRepeatInterval = 10;

    # ================================================================
    # VIRTUAL INPUT
    # ================================================================

    hardware.uinput.enable = true;

    boot.kernelModules = ["uinput"];

    # ================================================================
    # REMAPPING / INJECTION TOOLS
    # ================================================================

    environment.systemPackages = with pkgs; [
      numlockx
      ydotool
      wtype
      keyd
      evtest
    ];

    # keyd is available but must be opted into because it replaces the
    # kernel-level key mapping.
    services.keyd.enable = lib.mkDefault false;

    # ================================================================
    # NUMLOCK
    # ================================================================

    services.xserver.displayManager.sessionCommands = ''
      ${pkgs.numlockx}/bin/numlockx on
    '';
  };
}
