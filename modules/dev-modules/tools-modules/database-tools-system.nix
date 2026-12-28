{...}: {
  flake.nixosModules."database-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      atlas
      liquibase
    ];
  };
}
