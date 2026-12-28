{...}: {
  flake.nixosModules."jinja-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        jinja-lsp
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-jinja2
        tree-sitter-twig
        tree-sitter-tera
      ]);
  };
}
