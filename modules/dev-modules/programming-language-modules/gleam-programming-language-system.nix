{...}: {
  flake.nixosModules."gleam-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        gleam
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-gleam
      ]);
  };
}
