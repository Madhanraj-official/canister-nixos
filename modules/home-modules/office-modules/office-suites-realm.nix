{...}: {
  flake.homeModules = {
    "office-suites-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # libreoffice-qt
        onlyoffice-desktopeditors
        wpsoffice
      ];
    };
  };
}
