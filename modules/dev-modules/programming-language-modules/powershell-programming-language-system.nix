{...}: {
  flake.nixosModules."powershell-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        powershell
        powershell-editor-services
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-powershell
      ]);
  };
}
