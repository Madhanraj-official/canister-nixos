{...}: {
  flake.nixosModules."lua-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        lua
        lua-language-server
        luarocks-nix
        luarocks
        stylua
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-lua
      ]);
  };
}
