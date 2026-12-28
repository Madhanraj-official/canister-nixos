{...}: {
  flake.homeModules = {
    "image-processing-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        imagemagick
        graphicsmagick
        converseen
        pngquant
        optipng
        oxipng
        jpegoptim
        libwebp
        libavif
        libheif
      ];
    };
  };
}
