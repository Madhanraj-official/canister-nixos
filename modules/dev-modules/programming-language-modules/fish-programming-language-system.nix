{...}: {
  flake.nixosModules."fish-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        fish
        fish-lsp
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-fish
      ]);
  };
}
