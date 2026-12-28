{...}: {
  flake.nixosModules."yaml-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        yaml-language-server
        yamlfmt
        yamllint
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-yaml
      ]);
  };
}
