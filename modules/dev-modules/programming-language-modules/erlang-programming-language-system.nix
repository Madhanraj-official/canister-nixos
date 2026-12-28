{...}: {
  flake.nixosModules."erlang-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        beamPackages.erlang
        erlang-language-platform
        erlfmt
        rebar3
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-erlang
      ]);
  };
}
