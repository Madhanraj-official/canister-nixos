{...}: {
  flake.nixosModules."fsharp-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        fsautocomplete
        fantomas
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-fsharp
      ]);
  };
}
