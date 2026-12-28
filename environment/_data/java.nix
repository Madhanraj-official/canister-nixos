{...}: let
  HOME = "$HOME";
  lets = rec {
    inherit HOME;
    JAVA_USER_HOME = "${HOME}/.java";
    JAVA_USER_BIN = "${JAVA_USER_HOME}/bin";
    MAVEN_BIN = "${HOME}/.m2/bin";
    GRADLE_BIN = "${HOME}/.gradle/bin";
    KOTLIN_BIN = "${HOME}/.local/share/kotlin/bin";
  };

  vars = {};

  path = with lets; [
    JAVA_USER_BIN
    MAVEN_BIN
    GRADLE_BIN
    KOTLIN_BIN
  ];
in {
  inherit lets vars path;
}
