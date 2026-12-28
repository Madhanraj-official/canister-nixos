{...}: {
  flake.nixosModules."perl-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        perl
        perl-debug-adapter
        pls
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-perl
        tree-sitter-pod
      ]);
  };
}
