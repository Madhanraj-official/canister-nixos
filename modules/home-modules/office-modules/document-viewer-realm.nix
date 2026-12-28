{...}: {
  flake.homeModules = {
    "document-viewer-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        kdePackages.okular
        evince
        zathura
      ];
    };
  };
}
