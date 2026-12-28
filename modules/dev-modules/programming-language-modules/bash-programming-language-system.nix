{...}: {
  flake.nixosModules."bash-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        bash
        bash-language-server
        bashdb
        shellcheck
        shfmt
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-bash
        tree-sitter-elvish
      ]);
  };
}
