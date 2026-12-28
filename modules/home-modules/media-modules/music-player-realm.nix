{...}: {
  flake.homeModules = {
    "music-player-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        spotify
        rhythmbox
      ];
    };
  };
}
