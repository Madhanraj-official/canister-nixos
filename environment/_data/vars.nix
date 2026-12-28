{...}: let
  HOME = "$HOME";
  lets = {
    inherit HOME;
    EDITOR = "nvim";
    VISUAL = "nvim";
    PAGER = "less -R";
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    LESS = "-R --use-color -Dd+r -Du+b";
    TERM = "xterm-256color";
    COLORTERM = "truecolor";
    NIXPKGS_ALLOW_UNFREE = "1";
    NH_FLAKE = "/etc/nixos";
    KEYTIMEOUT = "1";
    HISTSIZE = "50000";
    HISTFILESIZE = "100000";
    HISTCONTROL = "ignoreboth:erasedups";
    DIRENV_LOG_FORMAT = "";
    GDK_BACKEND = "wayland,x11";
    QT_QPA_PLATFORM = "wayland;xcb";
    BAT_THEME = "TwoDark";
    FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";
    FZF_CTRL_T_COMMAND = "$FZF_DEFAULT_COMMAND";
    FZF_ALT_C_COMMAND = "fd --type d --hidden --follow --exclude .git";
    FZF_DEFAULT_OPTS = "--height 40% --layout=reverse --border";
    NODE_OPTIONS = "--max-old-space-size=4096";
    DOCKER_BUILDKIT = "1";
    COMPOSE_DOCKER_CLI_BUILD = "1";
    RUSTICL_ENABLE = "radeonsi";
  };

  vars = {
    EDITOR = lets.EDITOR;
    VISUAL = lets.VISUAL;
    PAGER = lets.PAGER;
    MANPAGER = lets.MANPAGER;
    LESS = lets.LESS;
    TERM = lets.TERM;
    COLORTERM = lets.COLORTERM;
    NIXPKGS_ALLOW_UNFREE = lets.NIXPKGS_ALLOW_UNFREE;
    NH_FLAKE = lets.NH_FLAKE;
    KEYTIMEOUT = lets.KEYTIMEOUT;
    HISTSIZE = lets.HISTSIZE;
    HISTFILESIZE = lets.HISTFILESIZE;
    HISTCONTROL = lets.HISTCONTROL;
    DIRENV_LOG_FORMAT = lets.DIRENV_LOG_FORMAT;
    GDK_BACKEND = lets.GDK_BACKEND;
    QT_QPA_PLATFORM = lets.QT_QPA_PLATFORM;
    BAT_THEME = lets.BAT_THEME;
    FZF_DEFAULT_COMMAND = lets.FZF_DEFAULT_COMMAND;
    FZF_CTRL_T_COMMAND = lets.FZF_CTRL_T_COMMAND;
    FZF_ALT_C_COMMAND = lets.FZF_ALT_C_COMMAND;
    FZF_DEFAULT_OPTS = lets.FZF_DEFAULT_OPTS;
    NODE_OPTIONS = lets.NODE_OPTIONS;
    DOCKER_BUILDKIT = lets.DOCKER_BUILDKIT;
    COMPOSE_DOCKER_CLI_BUILD = lets.COMPOSE_DOCKER_CLI_BUILD;
    RUSTICL_ENABLE = lets.RUSTICL_ENABLE;
  };

  path = [];
in {
  inherit lets vars path;
}
