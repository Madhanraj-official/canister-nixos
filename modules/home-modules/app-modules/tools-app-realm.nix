{...}: {
  flake.homeModules = {
    "tools-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        python3Packages.pyqt6
      ];
    };
  };
}
