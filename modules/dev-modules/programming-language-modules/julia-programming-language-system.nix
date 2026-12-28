{...}: {
  flake.nixosModules."julia-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        julia
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-julia
      ]);
  };
}
