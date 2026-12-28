{...}: {
  flake.nixosModules."r-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        R
        rPackages.languageserver
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-r
      ]);
  };
}
