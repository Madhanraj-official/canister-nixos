{...}: {
  flake.nixosModules."kotlin-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        kotlin
        kotlin-language-server
        ktlint
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-kotlin
      ]);
  };
}
