{...}: let
  HOME = "$HOME";

  lets = {
    inherit HOME;

    USER_BIN = "${HOME}/bin";
    LOCAL_BIN = "${HOME}/.local/bin";
    NIX_PROFILE_BIN = "${HOME}/.nix-profile/bin";
  };

  vars = {};

  path = with lets; [
    USER_BIN
    LOCAL_BIN
    NIX_PROFILE_BIN
  ];
in {
  inherit lets vars path;
}
