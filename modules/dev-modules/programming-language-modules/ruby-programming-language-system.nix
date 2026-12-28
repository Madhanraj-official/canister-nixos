{...}: {
  flake.nixosModules."ruby-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        ruby
        ruby-lsp
        rubyPackages.solargraph
        rubocop
        bundler
        rubyPackages.debug
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-ruby
      ]);
  };
}
