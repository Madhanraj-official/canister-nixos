{...}: {
  flake.homeModules = {
    "svg-graphics-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        potrace
        scour
      ];
    };
  };
}
