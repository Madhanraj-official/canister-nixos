{...}: {
  flake.nixosModules."nushell-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        nushell
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-nu
      ]);
  };
}
