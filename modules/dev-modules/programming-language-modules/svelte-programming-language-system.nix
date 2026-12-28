{...}: {
  flake.nixosModules."svelte-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        svelte-language-server
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-svelte
      ]);
  };
}
