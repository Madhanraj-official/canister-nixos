{pkgs, ...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    PUB_CACHE = "${HOME}/.pub-cache";
    PUB_BIN = "${PUB_CACHE}/bin";
    FLUTTER_ROOT = "${pkgs.flutter}";
    DART_SDK = "${FLUTTER_ROOT}/bin/cache/dart-sdk";
  };

  vars = {
    PUB_CACHE = lets.PUB_CACHE;
    FLUTTER_ROOT = lets.FLUTTER_ROOT;
    DART_SDK = lets.DART_SDK;
    CHROME_EXECUTABLE = "${pkgs.google-chrome}/bin/google-chrome";
  };

  path = [lets.PUB_BIN];
in {
  inherit lets vars path;
}
