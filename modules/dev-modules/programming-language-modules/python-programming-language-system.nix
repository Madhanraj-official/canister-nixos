{...}: {
  flake.nixosModules."python-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        python3
        pyright
        basedpyright
        python3Packages.python-lsp-server
        black
        pylint
        mypy
        python3Packages.debugpy
        uv
        poetry
        pipx
        pipenv
        hatch
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-python
      ]);
  };
}
