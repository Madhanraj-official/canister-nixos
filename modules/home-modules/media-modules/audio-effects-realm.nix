{...}: {
  flake.homeModules = {
    "audio-effects-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        easyeffects
      ];
    };
  };
}
