{...}: {
  flake.homeModules = {
    "three-d-creation-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        blender # 3D Creation Suite
        wings # Polygon mesh modeler
        # houdini
      ];
    };
  };
}
