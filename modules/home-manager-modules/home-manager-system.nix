{self, ...}: {
  flake.nixosModules."home-manager-system" = {
    imports = with self.nixosModules; [
      home-manager-setup-system
    ];
  };
}
