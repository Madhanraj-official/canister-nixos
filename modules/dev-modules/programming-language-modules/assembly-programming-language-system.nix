{...}: {
  flake.nixosModules."assembly-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        asm-lsp
        binutils
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-hare
        tree-sitter-linkerscript
      ]);
  };
}
