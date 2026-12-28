{...}: {
  flake.nixosModules."gpu-tools-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        glslang
        shaderc
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-glsl
        tree-sitter-wgsl
        tree-sitter-verilog
        tree-sitter-vhdl
      ]);
  };
}
