{...}: {
  flake.homeModules = {
    "lightweight-office-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        abiword
        gnumeric
      ];
    };
  };
}
