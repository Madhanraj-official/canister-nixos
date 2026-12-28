{...}: {
  flake.homeModules = {
    "media-players-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        mpv
        vlc
        ani-cli
      ];
    };
  };
}
