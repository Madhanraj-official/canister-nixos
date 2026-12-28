{...}: {
  flake.nixosModules."php-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        php
        phpactor
        phpantom-lsp
        intelephense
        phpstan
        phpPackages.php-cs-fixer
        phpPackages.composer
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-php
      ]);
  };
}
