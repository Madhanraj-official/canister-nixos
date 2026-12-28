{...}: {
  flake.nixosModules."elixir-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        beamPackages.elixir
        elixir-ls
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-elixir
        tree-sitter-heex
      ]);
  };
}
