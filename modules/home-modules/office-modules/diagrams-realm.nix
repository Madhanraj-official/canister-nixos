{...}: {
  flake.homeModules = {
    "diagrams-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # drawio
        dia
        yed
      ];
    };
  };
}
