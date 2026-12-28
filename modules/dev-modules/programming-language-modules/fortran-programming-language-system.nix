{...}: {
  flake.nixosModules."fortran-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        gfortran
        fortls
        fortran-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-fortran
      ]);
  };
}
