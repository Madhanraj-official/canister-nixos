{lib, ...}: {
  flake.nixosModules."font-style-system" = {pkgs, ...}: {
    stylix = {
      enable = lib.mkDefault true;
      enableReleaseChecks = false;
      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.victor-mono;
          name = "VictorMono Nerd Font";
        };
        sansSerif = {
          package = pkgs.inter;
          name = "Inter";
        };
        serif = {
          package = pkgs.ibm-plex;
          name = "IBM Plex Serif";
        };
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
        sizes = {
          terminal = 11;
          applications = 10;
          desktop = 10;
          popups = 9.5;
        };
      };
    };
  };
}
