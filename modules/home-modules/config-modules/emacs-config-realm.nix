{...}: {
  flake.homeModules = {
    "emacs-config-realm" = {...}: {
      programs.emacs = {
        enable = true;
        extraPackages = epkgs:
          with epkgs; [
            treesit-grammars.with-all-grammars
          ];
      };
    };
  };
}
