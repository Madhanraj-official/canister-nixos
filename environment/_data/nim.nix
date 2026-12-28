{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    NIM_HOME = "${HOME}/.nimble";
    NIM_BIN = "${NIM_HOME}/bin";
  };

  vars = {};

  path = [lets.NIM_BIN];
in {
  inherit lets vars path;
}
