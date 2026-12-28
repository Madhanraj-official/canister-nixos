{...}: {
  flake.nixosModules."d-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        ldc
        serve-d
        dub
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-d
      ]);
  };
}
