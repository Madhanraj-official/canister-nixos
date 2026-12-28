{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    RUBY_HOME = "${HOME}/.ruby";
    RUBY_BIN = "${RUBY_HOME}/bin";
    GEM_HOME = "${HOME}/.gem";
    GEM_BIN = "${GEM_HOME}/bin";
  };

  vars = {
    GEM_HOME = lets.GEM_HOME;
    GEM_PATH = lets.GEM_HOME;
  };

  path = [lets.RUBY_BIN lets.GEM_BIN];
in {
  inherit lets vars path;
}
