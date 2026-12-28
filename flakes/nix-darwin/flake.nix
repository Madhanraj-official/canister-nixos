{
  description = "madhanraj nix darwin configuration";

  inputs = import ../../channels/nixos.nix;

  # ================================================================
  # outputs
  # ================================================================

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} (
      inputs.import-tree [
        ../../dotfiles
        ../../environment
        ../../homes
        ../../modules
        ../../profiles
        ../../systems
        ../../shells
      ]
    );
}
