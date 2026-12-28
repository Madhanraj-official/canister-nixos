{...}: {
  flake.nixosModules."java-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        jdk
        jdt-language-server
        java-language-server
        google-java-format
        maven
        gradle
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-java
      ]);
  };
}
