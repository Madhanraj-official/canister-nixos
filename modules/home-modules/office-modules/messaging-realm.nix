{...}: {
  flake.homeModules = {
    "messaging-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        telegram-desktop
        signal-desktop
        element-desktop
        beeper
      ];
    };
  };
}
