{...}: {
  flake.nixosModules."odin-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        odin
        ols
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-odin
      ]);
  };
}
