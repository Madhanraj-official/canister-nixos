{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    LUA_HOME = "${HOME}/.lua";
    LUA_BIN = "${LUA_HOME}/bin";
    LUAROCKS_HOME = "${HOME}/.luarocks";
    LUAROCKS_BIN = "${LUAROCKS_HOME}/bin";
  };

  vars = {};

  path = [lets.LUA_BIN lets.LUAROCKS_BIN];
in {
  inherit lets vars path;
}
