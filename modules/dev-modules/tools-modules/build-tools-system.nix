{...}: {
  flake.nixosModules."build-tools-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        cmake
        ninja
        meson
        gnumake
        bazel
        buck2
        autoconf
        automake
        libtool
        pkg-config
        ccache
        blueprint-compiler
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-cmake
        tree-sitter-make
        tree-sitter-meson
        tree-sitter-blueprint
      ]);
  };
}
