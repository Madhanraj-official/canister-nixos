{...}: {
  flake.nixosModules."html-css-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        vscode-langservers-extracted
        vscode-css-languageserver
        vscode-json-languageserver
        css-variables-language-server
        prettier
        biome
        sass
        less
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-html
        tree-sitter-css
        tree-sitter-scss
        tree-sitter-glimmer
        tree-sitter-embedded-template
      ]);
  };
}
