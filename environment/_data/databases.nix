{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    POSTGRES_USER_HOME = "${HOME}/.postgres";
    POSTGRES_USER_BIN = "${POSTGRES_USER_HOME}/bin";
    MYSQL_USER_HOME = "${HOME}/.mysql";
    MYSQL_USER_BIN = "${MYSQL_USER_HOME}/bin";
    REDIS_USER_HOME = "${HOME}/.redis";
    REDIS_USER_BIN = "${REDIS_USER_HOME}/bin";
  };

  vars = {};

  path = [lets.POSTGRES_USER_BIN lets.MYSQL_USER_BIN lets.REDIS_USER_BIN];
in {
  inherit lets vars path;
}
