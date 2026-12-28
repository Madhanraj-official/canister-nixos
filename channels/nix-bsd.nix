let
  # Apps
  qylock = import ./apps/qylock.nix;

  apps = qylock;

  # Framework
  alien = import ./framework/alien.nix;
  flake-park = import ./framework/flake-park.nix;
  home-manager = import ./framework/home-manager.nix;
  nixda = import ./framework/nixda.nix;
  stylix = import ./framework/stylix.nix;

  framework = alien // flake-park // home-manager // nixda // stylix;

  # Package Manager
  canister-nixpkgs-unstable = import ./packages/canister-nixpkgs-unstable.nix;
  flatpak = import ./packages/flatpak.nix;
  nixpkgs = import ./packages/nix-bsd.nix;

  package-manager = canister-nixpkgs-unstable // flatpak // nixpkgs;

  # Final Combine
  nix-bsd = framework // package-manager // apps;
in
  nix-bsd
