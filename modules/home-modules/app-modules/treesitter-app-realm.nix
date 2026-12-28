{...}: {
  flake.homeModules = {
    "treesitter-app-realm" = {pkgs, ...}: {
      programs.neovim = {
        enable = true;
        plugins = with pkgs.vimPlugins; [
          # All Tree-sitter grammars bundled into one plugin.
          nvim-treesitter.withAllGrammars
        ];
      };
    };
  };
}
