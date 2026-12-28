{...}: {
  flake.homeModules = {
    "desktop-publishing-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        scribus
      ];
    };
  };
}
