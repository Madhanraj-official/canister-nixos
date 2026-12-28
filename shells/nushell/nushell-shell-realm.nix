{...}: {
  flake.homeModules."nushell-shell-realm" = {
    pkgs,
    lib,
    ...
  }: let
    aliases = import ./_nu-aliases.nix;
    functions = import ./_nu-functions.nix;
    packages = import ../_common/packages.nix {inherit pkgs;};

    aliasLines = lib.concatStringsSep "\n" (
      lib.mapAttrsToList (
        name: value: "alias ${builtins.toJSON name} = ${value}"
      )
      aliases
    );

    # Nu always resolves a `def` before an `alias`. Drop defs whose name is
    # already an alias so alias precedence matches bash/zsh/fish.
    activeFunctions = lib.filterAttrs (name: _: !(builtins.hasAttr name aliases)) functions;

    functionLines = lib.concatStringsSep "\n\n" (lib.attrValues activeFunctions);
  in {
    home.packages = packages;

    programs.nushell = {
      enable = true;

      # ============================================================
      # SETTINGS
      # ============================================================

      settings = {
        show_banner = false;
        edit_mode = "vi";
        buffer_editor = "nvim";
      };

      # ============================================================
      # ALIASES + FUNCTIONS + INIT
      # ============================================================

      extraConfig = ''
        # ==========================================================
        # ALIASES
        # ==========================================================

        ${aliasLines}

        # ==========================================================
        # FUNCTIONS
        # ==========================================================

        ${functionLines}

        # ==========================================================
        # STARSHIP
        # ==========================================================

        mkdir ($nu.data-dir | path join "vendor/autoload")

        starship init nu
          | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

        # ==========================================================
        # DIRENV
        # ==========================================================

        $env.config = ($env.config | upsert hooks.pre_prompt [{
          code: {||
            direnv export json
              | from json
              | default {}
              | load-env
          }
        }])
      '';
    };
  };
}
