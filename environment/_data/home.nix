{...}: let
  HOME = "$HOME";
  lets = {
    inherit HOME;
    XDG_CONFIG_HOME = "${HOME}/.config";
    XDG_DATA_HOME = "${HOME}/.local/share";
    XDG_CACHE_HOME = "${HOME}/.cache";
    XDG_STATE_HOME = "${HOME}/.local/state";
  };

  vars = {
    XDG_CONFIG_HOME = lets.XDG_CONFIG_HOME;
    XDG_DATA_HOME = lets.XDG_DATA_HOME;
    XDG_CACHE_HOME = lets.XDG_CACHE_HOME;
    XDG_STATE_HOME = lets.XDG_STATE_HOME;
  };

  path = [];
in {
  inherit lets vars path;
}
