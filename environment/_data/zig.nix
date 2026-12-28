{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    ZIG_HOME = "${HOME}/.zig";
    ZIG_BIN = "${ZIG_HOME}/bin";
  };

  vars = {};

  path = [lets.ZIG_BIN];
in {
  inherit lets vars path;
}
