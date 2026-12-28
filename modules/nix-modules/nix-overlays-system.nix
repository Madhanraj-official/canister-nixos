{...}: {
  flake.nixosModules."nix-overlays-system" = {inputs, ...}: {
    nixpkgs.overlays = with inputs; [
      canister-nixpkgs-unstable.overlays.default
      inputs.nur.overlays.default
    ];
  };
}
