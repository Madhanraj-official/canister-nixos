{...}: {
  flake.homeModules = {
    "screenshot-capture-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        flameshot
        grim
        slurp
      ];
    };
  };
}
