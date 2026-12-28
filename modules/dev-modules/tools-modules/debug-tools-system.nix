{...}: {
  flake.nixosModules."debug-tools-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        gdb
        strace
        ltrace
        lsof
        binutils
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-strace
      ]);
  };
}
