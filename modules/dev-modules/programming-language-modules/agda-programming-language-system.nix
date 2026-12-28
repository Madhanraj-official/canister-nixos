{...}: {
  flake.nixosModules."agda-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        agda
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-agda
      ]);
  };
}
