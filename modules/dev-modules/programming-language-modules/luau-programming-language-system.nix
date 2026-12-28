{...}: {
  flake.nixosModules."luau-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        luau
        luau-lsp
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-luau
      ]);
  };
}
