{lib, ...}: {
  flake.nixosModules."theme-style-system" = {
    pkgs,
    inputs,
    ...
  }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    stylix = {
      enable = lib.mkDefault true;

      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
      polarity = "dark";

      cursor = {
        package = pkgs.google-cursor;
        name = "GoogleDot-Black";
        size = 24;
      };

      opacity = {
        terminal = 0.90;
        applications = 0.95;
        desktop = 0.90;
        popups = 0.90;
      };

      targets = {
        plymouth.enable = false;
        grub.enable = false;
        qt.platform = lib.mkForce "qtct";
      };
    };
  };
}
