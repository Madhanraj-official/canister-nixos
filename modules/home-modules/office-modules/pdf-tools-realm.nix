{...}: {
  flake.homeModules = {
    "pdf-tools-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        pdfarranger
        qpdf
        pdftk
      ];
    };
  };
}
