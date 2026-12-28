{...}: {
  flake.nixosModules."go-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        go
        gopls
        go-tools
        golangci-lint
        delve
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-go
      ]);
  };
}
