{...}: let
  HOME = "$HOME";
  XDG_CONFIG_HOME = "${HOME}/.config";
  lets = {
    inherit HOME XDG_CONFIG_HOME;
    DOOM_BIN = "${XDG_CONFIG_HOME}/emacs/bin";
  };

  vars = {};

  path = [lets.DOOM_BIN];
in {
  inherit lets vars path;
}
