{...}: let
  HOME = "$HOME";
  XDG_DATA_HOME = "${HOME}/.local/share";
  lets = rec {
    inherit HOME XDG_DATA_HOME;
    NODE_HOME = "${HOME}/.node";
    NODE_BIN = "${NODE_HOME}/bin";
    NPM_HOME = "${HOME}/.npm";
    NPM_BIN = "${NPM_HOME}/bin";
    PNPM_HOME = "${XDG_DATA_HOME}/pnpm";
    BUN_HOME = "${HOME}/.bun";
    BUN_BIN = "${BUN_HOME}/bin";
    YARN_HOME = "${HOME}/.yarn";
    YARN_BIN = "${YARN_HOME}/bin";
    PUB_CACHE = "${HOME}/.pub-cache";
    PUB_BIN = "${PUB_CACHE}/bin";
  };

  vars = {
    PNPM_HOME = lets.PNPM_HOME;
    BUN_HOME = lets.BUN_HOME;
    BUN_INSTALL = lets.BUN_HOME;
  };

  path = [lets.NODE_BIN lets.NPM_BIN lets.PNPM_HOME lets.BUN_BIN lets.YARN_BIN lets.PUB_BIN];
in {
  inherit lets vars path;
}
