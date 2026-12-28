{...}: {
  flake.nixosModules."astro-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        astro-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-astro
      ]);
  };
}
