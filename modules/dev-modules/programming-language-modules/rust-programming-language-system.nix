{...}: {
  flake.nixosModules."rust-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        rustc
        rustup
        cargo
        rust-analyzer
        rustfmt
        clippy
        cargo-edit
        cargo-watch
        cargo-nextest
        cargo-binstall
        cargo-audit
        cargo-deny
        cargo-machete
        cargo-shear
        # cargo-llvm-cov
        cargo-tarpaulin
        cargo-mutants
        cargo-chef
        cargo-cross
        cargo-zigbuild
        cargo-ndk
        cargo-apk
        cargo-mobile2
        cargo-tauri
        cargo-component
        cargo-wasi
        cargo-leptos
        leptosfmt
        trunk
        cargo-lambda
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-rust
      ]);
  };
}
