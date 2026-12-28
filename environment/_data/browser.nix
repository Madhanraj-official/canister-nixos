{...}: let
  HOME = "$HOME";
  XDG_CONFIG_HOME = "${HOME}/.config";
  lets = {
    inherit HOME XDG_CONFIG_HOME;
    CHROME_CONFIG_HOME = "${XDG_CONFIG_HOME}/google-chrome";
    CHROMIUM_CONFIG_HOME = "${XDG_CONFIG_HOME}/chromium";
  };

  vars = {
    CHROME_CONFIG_HOME = lets.CHROME_CONFIG_HOME;
    CHROMIUM_CONFIG_HOME = lets.CHROMIUM_CONFIG_HOME;
  };

  path = [];
in {
  inherit lets vars path;
}
