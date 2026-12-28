{...}: {
  flake.nixosModules."racket-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        racket
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-scheme
      ]);
  };
}
