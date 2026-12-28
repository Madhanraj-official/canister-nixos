{...}: {
  flake.nixosModules."graphql-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        graphql-language-service-cli
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-graphql
      ]);
  };
}
