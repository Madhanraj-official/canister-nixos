{...}: {
  flake.homeModules = {
    "local-sharing-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        localsend
      ];
    };
  };
}
