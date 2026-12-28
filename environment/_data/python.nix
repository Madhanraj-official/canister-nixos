{...}: let
  HOME = "$HOME";
  XDG_DATA_HOME = "${HOME}/.local/share";
  XDG_CACHE_HOME = "${HOME}/.cache";
  lets = rec {
    inherit HOME XDG_DATA_HOME XDG_CACHE_HOME;
    UV_HOME = "${XDG_DATA_HOME}/uv";
    UV_BIN = "${UV_HOME}/bin";
    UV_CACHE_DIR = "${XDG_CACHE_HOME}/uv";
    PIPX_HOME = "${XDG_DATA_HOME}/pipx";
    PIPX_BIN = "${PIPX_HOME}/bin";
    PYTHONDONTWRITEBYTECODE = "1";
    PYTHONUNBUFFERED = "1";
    NPM_CONFIG_USERCONFIG = "${HOME}/.npmrc";
  };

  vars = {
    UV_CACHE_DIR = lets.UV_CACHE_DIR;
    PIPX_HOME = lets.PIPX_HOME;
    PYTHONDONTWRITEBYTECODE = lets.PYTHONDONTWRITEBYTECODE;
    PYTHONUNBUFFERED = lets.PYTHONUNBUFFERED;
    NPM_CONFIG_USERCONFIG = lets.NPM_CONFIG_USERCONFIG;
  };

  path = [lets.PIPX_BIN lets.UV_BIN];
in {
  inherit lets vars path;
}
