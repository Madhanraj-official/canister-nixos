{...}: {
  flake.homeModules = {
    "three-d-printing-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        cura-appimage
        curaengine_stable
        exhibit
      ];
    };
  };
}
