{ ... }:

let
  HOME = "$HOME";

  lets = {
    inherit HOME;

    CARGO_HOME = "${HOME}/.cargo";
    RUSTUP_HOME = "${HOME}/.rustup";

    CARGO_BIN = "${lets.CARGO_HOME}/bin";
  };

  vars = {
    inherit (lets)
      CARGO_HOME
      RUSTUP_HOME;
  };

  path = [
    lets.CARGO_BIN
  ];
in
{
  inherit lets vars path;
}
