{...}: {
  flake.homeModules."xonsh-shell-realm" = {
    pkgs,
    lib,
    ...
  }: let
    aliases = import ./_xonsh-aliases.nix;
    functions = import ./_xonsh-functions.nix;
    packages = import ../_common/packages.nix {inherit pkgs;};

    aliasLines = lib.concatStringsSep "\n" (
      lib.mapAttrsToList (
        name: tokens: "aliases[${builtins.toJSON name}] = [${lib.concatMapStringsSep " " (token: builtins.toJSON token) tokens}];"
      )
      aliases
    );
  in {
    home.packages = packages ++ [pkgs.xonsh];

    xdg.configFile."xonsh/rc.xsh".text = ''
      # ============================================================
      # FUNCTIONS
      # ============================================================

      ${functions}

      # ============================================================
      # ALIASES
      # ============================================================

      # Assigned after the callables so aliases win on name collisions,
      # matching bash/zsh/fish precedence.
      ${aliasLines}

      # ============================================================
      # SHELL OPTIONS
      # ============================================================

      $XONSH_VI_MODE = True
      $XONSH_HISTORY_SIZE = 50000

      # ============================================================
      # STARSHIP
      # ============================================================

      execx($(starship init xonsh))

      # ============================================================
      # DIRENV
      # ============================================================

      execx($(direnv hook xonsh))
    '';
  };
}
