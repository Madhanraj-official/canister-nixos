{...}: {
  flake.nixosModules."elm-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        elmPackages.elm
        elmPackages.elm-format
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-elm
      ]);
  };
}
