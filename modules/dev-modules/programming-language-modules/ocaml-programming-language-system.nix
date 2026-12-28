{...}: {
  flake.nixosModules."ocaml-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        ocaml
        ocamlPackages.ocaml-lsp
        ocamlformat
        opam
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-ocaml
      ]);
  };
}
