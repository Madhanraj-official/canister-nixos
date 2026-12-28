{...}: {
  flake.nixosModules."nix-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        nix
        nixd
        nil
        alejandra
        nixpkgs-fmt
        statix
        deadnix
        nh
        nix-output-monitor
        nvd
        nix-tree
        nix-index
        nix-init
        nix-prefetch-git
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-nix
      ]);
  };
}
