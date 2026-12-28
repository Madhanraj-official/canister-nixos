{...}: let
  HOME = "$HOME";

  lets = {
    inherit HOME;
    # PHP
    COMPOSER_BIN = "${HOME}/.config/composer/vendor/bin";
  };

  vars = {};

  path = with lets; [
    COMPOSER_BIN
  ];
in {
  inherit lets vars path;
}
