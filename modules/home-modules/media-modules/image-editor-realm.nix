{...}: {
  flake.homeModules = {
    "image-editor-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        gimp
        krita
        # inkscape
        pinta
        photocraft
        lightcraft
        vectorcraft
        # mypaint
      ];
    };
  };
}
