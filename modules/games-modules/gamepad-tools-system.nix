{...}: {
  flake.nixosModules."gamepad-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      antimicrox
      evtest
      jstest-gtk
      joystickwake
      dualsensectl
      input-remapper
      gamepad-tool
    ];
  };
}
