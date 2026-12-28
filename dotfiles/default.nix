{...}: {
  flake.homeModules.dotfiles-realm = {
    config,
    lib,
    pkgs,
    ...
  }: let
    condition = false;
    # Current username, e.g. "madhanraj-official"
    homeUser = config.home.username;

    # Current home directory, e.g. "/home/madhanraj-official"
    homeDir = config.home.homeDirectory;

    # Root directory containing all your dotfiles
    dotfiles = "${homeDir}/.dotfile/nixos/home/${homeUser}/dotfiles";

    # Create a symlink directly to a file/directory outside /nix/store
    # synkin1 = config.lib.file.mkOutOfStoreSymlink;
    synkin1 = path:
      if condition
      then config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}"
      else ./. + "/${path}";
  in {
    # ─────────────────────────────────────────────
    # Shell
    # ─────────────────────────────────────────────
    home.file =
      {
        # ".bashrc".source = symlink ".bashrc";
        # ".zshrc".source = symlink ".zshrc";
        # ".zshenv".source = symlink ".zshenv";

        ".xonshrc".source = synkin1 ".xonshrc";
        ".flutter".source = synkin1 ".flutter";

        # ───────────────────────────────────────────
        # Git
        # ───────────────────────────────────────────

        ".gitconfig".source = synkin1 ".gitconfig";

        # ───────────────────────────────────────────
        # GTK / Qt themes
        # ───────────────────────────────────────────

        # ".themes".source = symlink "theme/gtk";
        # ".icons".source = symlink "icons";
        # ".local/share/icons".source = symlink "icons";
        # ".config/kcminputrc".source = symlink "kcminputrc";
        # ".config/Kvantum".source = symlink "theme/qt";

        # ───────────────────────────────────────────
        # Window managers
        # ───────────────────────────────────────────

        ".config/hypr".source = "${pkgs.canister-hyprland}/share/hyprland";
        ".config/sway".source = synkin1 "sway";
        ".config/niri".source = synkin1 "niri";

        # ───────────────────────────────────────────
        # Wayland / desktop
        # ───────────────────────────────────────────

        ".config/waybar".source = synkin1 "waybar";
        ".config/wayvibes".source = synkin1 "wayvibes";

        # ───────────────────────────────────────────
        # Terminals
        # ───────────────────────────────────────────

        ".config/kitty".source = synkin1 "kitty";
        ".config/foot".source = synkin1 "foot";
        ".config/ghosty".source = synkin1 "ghosty";

        # ───────────────────────────────────────────
        # Terminal tools
        # ───────────────────────────────────────────

        ".config/zellij".source = synkin1 "zellij";
        ".config/starship.toml".source = synkin1 "starship.toml";

        ".tmux.conf".source = synkin1 ".tmux.conf";

        # ───────────────────────────────────────────
        # Editors
        # ───────────────────────────────────────────

        ".config/myvim".source = synkin1 "myvim";
        ".config/sublime-text".source = synkin1 "sublime-text";

        # ───────────────────────────────────────────
        # Applications
        # ───────────────────────────────────────────

        ".config/qutebrowser".source = synkin1 "qutebrowser";

        # ".config/mpv".source = symlink "mpv";
        # ".config/ranger".source = symlink "ranger";

        ".config/easyeffects".source = synkin1 "easyeffects";

        # ───────────────────────────────────────────
        # GTK
        # ───────────────────────────────────────────

        # ".gtkrc".source = symlink "gtkrc";
        # ".gtkrc-2.0".source = symlink ".gtkrc-2.0";

        # ───────────────────────────────────────────
        # KDE
        # ───────────────────────────────────────────

        # ".config/kdeglobals".source = symlink "kdeglobals";
        # ".config/kded5rc".source = symlink "kded5rc";
        # ".config/kded6rc".source = symlink "kded6rc";

        # ───────────────────────────────────────────
        # Desktop / MIME
        # ───────────────────────────────────────────

        ".config/mimeapps.list".source = synkin1 "mimeapps.list";
        ".config/user-dirs.dirs".source = synkin1 "user-dirs.dirs";
        ".config/user-dirs.locale".source = synkin1 "user-dirs.locale";

        # ───────────────────────────────────────────
        # Audio
        # ───────────────────────────────────────────

        ".config/pavucontrol.ini".source = synkin1 "pavucontrol.ini";
      }
      // lib.optionalAttrs (pkgs ? canister-hyprland) {
        ".config/hypr".source = "${pkgs.canister-hyprland}/share/hyprland";
      };
  };
}
