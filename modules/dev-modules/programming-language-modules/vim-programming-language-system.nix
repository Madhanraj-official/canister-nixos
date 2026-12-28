{...}: {
  flake.nixosModules."vim-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        vim-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-vim
      ]);
  };
}
