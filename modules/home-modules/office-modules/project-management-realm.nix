{...}: {
  flake.homeModules = {
    "project-management-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        clickup
      ];
    };
  };
}
