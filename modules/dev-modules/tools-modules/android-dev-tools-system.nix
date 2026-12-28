{...}: {
  flake.nixosModules."android-dev-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      android-dex
    ];
  };
}
