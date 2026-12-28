{...}: {
  flake.nixosModules."javascript-typescript-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        nodejs
        typescript
        typescript-language-server
        eslint
        eslint_d
        prettier
        biome
        pnpm
        yarn
        bun
        deno
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-javascript
        tree-sitter-typescript
        tree-sitter-tsx
        tree-sitter-rescript
        tree-sitter-jsdoc
      ]);
  };
}
