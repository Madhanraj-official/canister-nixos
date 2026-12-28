{...}: {
  flake.homeModules."bash-shell-realm" = {pkgs, ...}: let
    aliases = import ../_common/aliases.nix;
    functions = import ../_common/functions.nix;
    packages = import ../_common/packages.nix {inherit pkgs;};
  in {
    home.packages = packages;

    programs.bash = {
      enable = true;
      enableCompletion = true;

      # ============================================================
      # ALIASES
      # ============================================================

      shellAliases = aliases;

      # ============================================================
      # OPTIONS
      # ============================================================

      shellOptions = [
        "histappend"
        "checkwinsize"
        "globstar"
        "extglob"
      ];

      historySize = 50000;
      historyFileSize = 100000;
      historyControl = [
        "ignoredups"
        "ignorespace"
        "erasedups"
      ];

      # ============================================================
      # INIT
      # ============================================================

      initExtra = ''
        # ==========================================================
        # FUNCTIONS
        # ==========================================================

        ${functions.common}

        # ==========================================================
        # VI MODE
        # ==========================================================

        set -o vi

        bind -m vi-insert '"\C-p": previous-history'
        bind -m vi-insert '"\C-n": next-history'

        # ==========================================================
        # FZF
        # ==========================================================

        source ${pkgs.fzf}/share/fzf/key-bindings.bash
        source ${pkgs.fzf}/share/fzf/completion.bash

        # ==========================================================
        # STARSHIP
        # ==========================================================

        eval "$(starship init bash)"

        # ==========================================================
        # DIRENV
        # ==========================================================

        eval "$(direnv hook bash)"
      '';
    };
  };
}
