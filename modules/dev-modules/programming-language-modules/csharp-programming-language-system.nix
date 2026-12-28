{...}: {
  flake.nixosModules."csharp-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        dotnet-sdk
        omnisharp-roslyn
        csharp-ls
        netcoredbg
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-c-sharp
      ]);
  };
}
