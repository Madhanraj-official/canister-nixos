{...}: {
  flake.homeModules = {
    "image-metadata-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        exiftool
      ];
    };
  };
}
