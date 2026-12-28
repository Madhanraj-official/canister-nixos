{...}: {
  flake.nixosModules."lts-kernal-system" = {pkgs, ...}: {
    myconfig.kernel.packages = pkgs.linuxPackages;
  };
}
