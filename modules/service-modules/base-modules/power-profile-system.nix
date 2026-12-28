{...}: {
  flake.nixosModules."power-profile-system" = {...}: {
    services.power-profiles-daemon.enable = false;
  };
}
