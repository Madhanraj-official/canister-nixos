{...}: {
  flake.nixosModules."json-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        vscode-json-languageserver
        prettier
        biome
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-json
        tree-sitter-json5
        tree-sitter-hjson
        tree-sitter-jsonnet
      ]);
  };
}
