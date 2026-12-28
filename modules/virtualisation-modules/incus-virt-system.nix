{...}: {
  flake.nixosModules."incus-virt-system" = {...}: {
    virtualisation.incus.enable = true;
  };
}
