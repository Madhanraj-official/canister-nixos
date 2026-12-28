{...}: {
  flake.nixosModules."zig-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        zig
        zls
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-zig
      ]);
  };
}
