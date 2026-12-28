{...}: {
  flake.nixosModules."clojure-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        clojure
        clojure-lsp
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-commonlisp
      ]);
  };
}
