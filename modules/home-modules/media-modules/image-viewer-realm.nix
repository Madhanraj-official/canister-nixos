{...}: {
  flake.homeModules = {
    "image-viewer-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        imv
        nsxiv
      ];
    };
  };
}
