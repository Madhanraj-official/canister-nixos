# channels/default.nix
let
  # Apps (A-Z)
  cachyos-kernal = import ./apps/cachyos-kernal.nix;
  caelestia = import ./apps/caelestia.nix;
  helium-browser = import ./apps/helium-browser.nix;
  hyprland = import ./apps/hyprland.nix;
  noctalia = import ./apps/noctalia.nix;
  nvim = import ./apps/nvim.nix;
  qylock = import ./apps/qylock.nix;
  secure-boot = import ./apps/secure-boot.nix;

  apps =
    cachyos-kernal
    // caelestia
    // helium-browser
    // hyprland
    // noctalia
    // nvim
    // qylock
    // secure-boot;

  # Frameworks (A-Z)
  alien = import ./frameworks/alien.nix;
  flake-part = import ./frameworks/flake-part.nix;
  home-manager = import ./frameworks/home-manager.nix;
  nixda = import ./frameworks/nixda.nix;
  stylix = import ./frameworks/stylix.nix;

  framework = alien // flake-part // home-manager // nixda // stylix;

  # Package Manager (A-Z)
  canister-nixpkgs-unstable = import ./packages/canister-nixpkgs-unstable.nix;
  flatpak = import ./packages/flatpak.nix;
  nixpkgs = import ./packages/nixpkgs.nix;
  snapd = import ./packages/snapd.nix;

  package-manager = canister-nixpkgs-unstable // flatpak // nixpkgs // snapd;

  # Final Combine
  nixos = framework // package-manager // apps;
in
  nixos
