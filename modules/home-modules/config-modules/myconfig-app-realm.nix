{lib, ...}: {
  flake.homeModules = {
    "myconfig-app-realm" = {pkgs, ...}: {
      # `canister-hyprland` is provided by the canister overlay, which is only
      # applied on profiles that import `nix-overlays-system`. Keep this module
      # usable on every host by skipping the package when it is unavailable.
      home.packages = lib.optional (pkgs ? canister-hyprland) pkgs.canister-hyprland;
    };
  };
}
