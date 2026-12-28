{...}: {
  flake.nixosModules."haskell-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        ghc
        haskell-language-server
        fourmolu
        hlint
        ormolu
        cabal-install
        stack
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-haskell
      ]);
  };
}
