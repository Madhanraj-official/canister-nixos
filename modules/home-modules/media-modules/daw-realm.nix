{...}: {
  flake.homeModules = {
    "daw-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        ardour
        reaper
      ];
    };
  };
}
