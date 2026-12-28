{...}: {
  flake.homeModules = {
    "cad-modeling-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        freecad # Parametric 3D CAD modeler
        openscad # Programmatic 3D CAD
        solvespace # Parametric 3D CAD
        librecad # 2D CAD
        qcad # 2D CAD
        # brlcad # Solid modeling CAD system
        sweethome3d
        cadcraft
      ];
    };
  };
}
