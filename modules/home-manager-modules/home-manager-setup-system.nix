{inputs, ...}: {
  flake.nixosModules."home-manager-setup-system" = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      backupFileExtension = "backup";

      useGlobalPkgs = true;
      useUserPackages = false;
      extraSpecialArgs = {inherit inputs;};

      sharedModules = [
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
        # inputs.nur.modules.homeManager.default
      ];
    };
  };
}
