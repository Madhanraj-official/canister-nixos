{...}: {
  flake.nixosModules."dart-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        dart
        flutter
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-dart
      ]);
  };
}
