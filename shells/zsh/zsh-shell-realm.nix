{...}: {
  flake.homeModules."zsh-shell-realm" = {pkgs, ...}: let
    aliases = import ../_common/aliases.nix;
    functions = import ../_common/functions.nix;
    keybinds = import ../_common/zsh-keybind.nix;
    packages = import ../_common/packages.nix {inherit pkgs;};
  in {
    home.packages = packages;

    programs.zsh = {
      enable = true;
      enableCompletion = true;

      # ============================================================
      # ALIASES
      # ============================================================

      shellAliases = aliases;

      # ============================================================
      # PLUGINS
      # ============================================================

      plugins = [
        {
          name = "zsh-autosuggestions";
          src = pkgs.zsh-autosuggestions;
        }

        {
          name = "zsh-syntax-highlighting";
          src = pkgs.zsh-syntax-highlighting;
        }

        {
          name = "zsh-completions";
          src = pkgs.zsh-completions;
        }
      ];

      # ============================================================
      # INIT
      # ============================================================

      initContent = ''
        # ==========================================================
        # OPTIONS
        # ==========================================================

        setopt AUTO_CD
        setopt AUTO_PUSHD
        setopt PUSHD_IGNORE_DUPS
        setopt CORRECT

        setopt HIST_IGNORE_DUPS
        setopt HIST_IGNORE_SPACE
        setopt SHARE_HISTORY

        # ==========================================================
        # FUNCTIONS
        # ==========================================================

        ${functions.common}

        # ==========================================================
        # VI MODE
        # ==========================================================

        bindkey -v

        export KEYTIMEOUT=1

        bindkey -M viins '^P' up-line-or-history
        bindkey -M viins '^N' down-line-or-history

        # ==========================================================
        # CUSTOM KEYBINDS
        # ==========================================================

        ${keybinds.vimMode}

        # ==========================================================
        # COMPLETION
        # ==========================================================

        zstyle ':completion:*' menu select

        zstyle ':completion:*' matcher-list \
          'm:{a-z}={A-Z}' \
          'r:|[._-]=* r:|=*'

        zstyle ':completion:*' list-colors \
          ''${(s.:.)LS_COLORS}

        # ==========================================================
        # FZF
        # ==========================================================

        source ${pkgs.fzf}/share/fzf/key-bindings.zsh
        source ${pkgs.fzf}/share/fzf/completion.zsh

        # ==========================================================
        # STARSHIP
        # ==========================================================

        eval "$(starship init zsh)"

        # ==========================================================
        # DIRENV
        # ==========================================================

        eval "$(direnv hook zsh)"
      '';
    };
  };
}
