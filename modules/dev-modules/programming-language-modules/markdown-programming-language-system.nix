{...}: {
  flake.nixosModules."markdown-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        marksman
        md-lsp
        mdx-language-server
        markdownlint-cli
        typos-lsp
        textlsp
        vale
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-markdown
        tree-sitter-markdown-inline
        tree-sitter-org
        tree-sitter-typst
      ]);
  };
}
