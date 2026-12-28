{...}: let
  HOME = "$HOME";
  XDG_CONFIG_HOME = "${HOME}/.config";
  lets = {
    inherit HOME XDG_CONFIG_HOME;
    DOCKER_CONFIG = "${HOME}/.docker";
    PODMAN_CONFIG = "${XDG_CONFIG_HOME}/containers";
    CONTAINER_HOST = "unix:///run/user/1000/podman/podman.sock";
  };

  vars = {
    DOCKER_CONFIG = lets.DOCKER_CONFIG;
    PODMAN_CONFIG = lets.PODMAN_CONFIG;
    CONTAINER_HOST = lets.CONTAINER_HOST;
  };

  path = [];
in {
  inherit lets vars path;
}
