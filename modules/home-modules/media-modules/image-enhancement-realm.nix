{...}: {
  flake.homeModules = {
    "image-enhancement-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        upscayl
      ];
    };
  };
}
