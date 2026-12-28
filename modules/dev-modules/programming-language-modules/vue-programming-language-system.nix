{...}: {
  flake.nixosModules."vue-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        vue-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-vue
      ]);
  };
}
