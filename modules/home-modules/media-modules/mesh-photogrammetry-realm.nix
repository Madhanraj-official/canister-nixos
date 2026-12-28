{...}: {
  flake.homeModules = {
    "mesh-photogrammetry-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        meshlab # 3D mesh processing
        # meshroom # Photogrammetry 3D reconstruction
      ];
    };
  };
}
