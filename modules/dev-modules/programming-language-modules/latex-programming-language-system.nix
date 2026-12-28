{...}: {
  flake.nixosModules."latex-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        texlab
        ltex-ls-plus
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-latex
        tree-sitter-bibtex
      ]);
  };
}
