{ ...}: {
  flake.nixosModules.droidloom-virt-system = {inputs,...}: {
    imports = [
      inputs.droidloom.nixosModules.default
    ];

    programs.droidloom = {
      enable = true;
      gapps = true;
    };
  };
}
