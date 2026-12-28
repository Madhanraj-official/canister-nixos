{...}: {
  flake.nixosModules."swift-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        swift
        swiftpm
        sourcekit-lsp
        swift-format
        swiftlint
        swiftPackages.swift-docc
        protoc-gen-swift
        swiftpm2nix
        cargo-swift
        swiftPackages.swift-driver
        swift-corelibs-libdispatch
        xtool
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-swift
      ]);
  };
}
