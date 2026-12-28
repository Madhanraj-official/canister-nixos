{...}: {
  flake.homeModules."theme-style-realm" = {
    lib,
    pkgs,
    ...
  }: {
    home.packages = with pkgs; [
      papirus-icon-theme
      kdePackages.breeze-icons
      libsForQt5.qt5ct
      kdePackages.qt6ct
      libsForQt5.qtstyleplugin-kvantum
      kdePackages.qtstyleplugin-kvantum
    ];

    gtk = {
      enable = true;
      iconTheme = {
        package = pkgs.gruvbox-plus-icons;
        name = "Gruvbox-Plus-Dark";
      };
    };

    qt = {
      enable = true;
      # Use lib.mkForce if Stylix's NixOS Qt module also sets qt.platformTheme
      platformTheme.name = lib.mkForce "qtct";
      style.name = lib.mkForce "kvantum";
    };
  };
}
