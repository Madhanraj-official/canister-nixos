{...}: {
  flake.nixosModules."c-cpp-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        gcc
        clang
        clang-tools
        ccls
        cmake
        ninja
        meson
        gnumake
        pkg-config
        ccache
        vcpkg
        # conan
        cppcheck
        gdb
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-c
        tree-sitter-cpp
      ]);
  };
}
