{...}: {
  flake.nixosModules."groovy-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        groovy
        groovy-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-groovy
      ]);
  };
}
