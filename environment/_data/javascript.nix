{...}: let
  HOME = "$HOME";

  lets = {
    inherit HOME;

    NPM_BIN = "${HOME}/.npm-global/bin";
    PNPM_BIN = "${HOME}/.local/share/pnpm";
    BUN_BIN = "${HOME}/.bun/bin";
    DENO_BIN = "${HOME}/.deno/bin";
  };

  vars = {};

  path = with lets; [
    NPM_BIN
    PNPM_BIN
    BUN_BIN
    DENO_BIN
  ];
in {
  inherit lets vars path;
}
