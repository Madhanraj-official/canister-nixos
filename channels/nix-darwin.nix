let
  # Apps
  helium-browser = import ./apps/helium-browser.nix;

  apps = helium-browser;

  # Framework
  alien = import ./framework/alien.nix;
  flake-park = import ./framework/flake-park.nix;
  home-manager = import ./framework/home-manager.nix;
  nixda = import ./framework/nixda.nix;
  stylix = import ./framework/stylix.nix;

  framework = alien // flake-park // home-manager // nixda // stylix;

  # Package Manager
  canister-nixpkgs-unstable = import ./packages/canister-nixpkgs-unstable.nix;
  nixpkgs = import ./packages/nixpkgs.nix;

  package-manager = canister-nixpkgs-unstable // nixpkgs;

  # Final Combine
  nixos = framework // package-manager // apps;
in
  nixos
