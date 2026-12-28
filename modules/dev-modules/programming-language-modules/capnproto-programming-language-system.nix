{...}: {
  flake.nixosModules."capnproto-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        capnproto
        capnproto-java
        capnproto-rust
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-capnp
      ]);
  };
}
