{...}: let
  HOME = "$HOME";
  lets = {
    inherit HOME;
  };

  vars = {};

  path = [];
in {
  inherit lets vars path;
}
