{...}: {
  flake.nixosModules."wasm-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      wasm-bindgen-cli
      wasm-pack
      wasm-tools
      binaryen
      wabt
      # wasmtime
      wasm-language-tools
    ];
  };
}
