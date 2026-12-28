{...}: {
  flake.nixosModules."toml-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        taplo
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-toml
      ]);
  };
}
