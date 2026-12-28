{...}: {
  flake.nixosModules."scala-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        scala
        metals
        scalafmt
        sbt
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-scala
      ]);
  };
}
