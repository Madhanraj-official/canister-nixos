{...}: {
  flake.nixosModules."environment-base-system" = {
    pkgs,
    config,
    ...
  }: let
    # ── Import every environment data module ──────────────────────────
    home = import ./_data/home.nix {inherit pkgs config;};
    bin = import ./_data/bin.nix {inherit pkgs config;};
    path = import ./_data/path.nix {inherit pkgs config;};
    vars = import ./_data/vars.nix {inherit pkgs config;};
    shell = import ./_data/shell.nix {inherit pkgs config;};
    nix = import ./_data/nix.nix {inherit pkgs config;};
    history = import ./_data/history.nix {inherit pkgs config;};
    xdg = import ./_data/xdg.nix {inherit pkgs config;};
    rust = import ./_data/rust.nix {inherit pkgs config;};
    go = import ./_data/go.nix {inherit pkgs config;};
    python = import ./_data/python.nix {inherit pkgs config;};
    node = import ./_data/node.nix {inherit pkgs config;};
    dart = import ./_data/dart.nix {inherit pkgs config;};
    javascript = import ./_data/javascript.nix {inherit pkgs config;};
    php = import ./_data/php.nix {inherit pkgs config;};
    android = import ./_data/android.nix {inherit pkgs config;};
    java = import ./_data/java.nix {inherit pkgs config;};
    ruby = import ./_data/ruby.nix {inherit pkgs config;};
    dotnet = import ./_data/dotnet.nix {inherit pkgs config;};
    lua = import ./_data/lua.nix {inherit pkgs config;};
    julia = import ./_data/julia.nix {inherit pkgs config;};
    zig = import ./_data/zig.nix {inherit pkgs config;};
    nim = import ./_data/nim.nix {inherit pkgs config;};
    databases = import ./_data/databases.nix {inherit pkgs config;};
    cloud = import ./_data/cloud.nix {inherit pkgs config;};
    containers = import ./_data/containers.nix {inherit pkgs config;};
    browser = import ./_data/browser.nix {inherit pkgs config;};
    tools = import ./_data/tools.nix {inherit pkgs config;};
    wayland = import ./_data/wayland.nix {inherit pkgs config;};
    emacs = import ./_data/emacs.nix {inherit pkgs config;};

    # ── Combine all lets ──────────────────────────────────────────────
    #     allLets =
    #       home.lets
    #       // bin.lets
    #       // path.lets
    #       // vars.lets
    #       // shell.lets
    #       // nix.lets
    #       // history.lets
    #       // xdg.lets
    #       // rust.lets
    #       // go.lets
    #       // python.lets
    #       // node.lets
    #       // dart.lets
    #       // android.lets
    #       // java.lets
    #       // ruby.lets
    #       // dotnet.lets
    #       // lua.lets
    #       // julia.lets
    #       // zig.lets
    #       // nim.lets
    #       // databases.lets
    #       // cloud.lets
    #       // containers.lets
    #       // browser.lets // tools.lets // wayland.lets // emacs.lets;
    #
    # ── Combine all environment variables ─────────────────────────────
    allVars =
      home.vars
      // bin.vars
      // path.vars
      // vars.vars
      // shell.vars
      // nix.vars
      // history.vars
      // xdg.vars
      // rust.vars
      // go.vars
      // python.vars
      // node.vars
      // dart.vars
      // javascript.vars
      // php.vars
      // android.vars
      // java.vars
      // ruby.vars
      // dotnet.vars
      // lua.vars
      // julia.vars
      // zig.vars
      // nim.vars
      // databases.vars
      // cloud.vars
      // containers.vars
      // browser.vars // tools.vars // wayland.vars // emacs.vars;

    # ── Combine all PATH session entries ──────────────────────────────
    allPath =
      home.path
      ++ bin.path
      ++ path.path
      ++ vars.path
      ++ shell.path
      ++ nix.path
      ++ history.path
      ++ xdg.path
      ++ rust.path
      ++ go.path
      ++ python.path
      ++ node.path
      ++ dart.path
      ++ javascript.path
      ++ php.path
      ++ android.path
      ++ java.path
      ++ ruby.path
      ++ dotnet.path
      ++ lua.path
      ++ julia.path
      ++ zig.path
      ++ nim.path
      ++ databases.path
      ++ cloud.path
      ++ containers.path
      ++ browser.path ++ tools.path ++ wayland.path ++ emacs.path;
  in {
    environment.variables = allVars;

    environment.sessionVariables = {
      PATH = allPath;
    };
  };
}
