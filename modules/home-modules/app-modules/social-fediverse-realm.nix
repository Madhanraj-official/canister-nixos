{...}: {
  flake.homeModules = {
    "social-fediverse-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        kdePackages.tokodon
      ];
    };
  };
}
