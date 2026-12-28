{...}: let
  HOME = "$HOME";
  XDG_DATA_HOME = "${HOME}/.local/share";
  lets = rec {
    inherit HOME XDG_DATA_HOME;
    JULIA_HOME = "${XDG_DATA_HOME}/julia";
    JULIA_BIN = "${JULIA_HOME}/bin";
  };

  vars = {};

  path = [lets.JULIA_BIN];
in {
  inherit lets vars path;
}
