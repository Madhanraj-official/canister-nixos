{...}: {
  flake.nixosModules."provisioning-tools-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      packer
      vagrant
    ];
  };
}
