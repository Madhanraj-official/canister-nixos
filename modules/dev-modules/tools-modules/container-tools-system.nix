{...}: {
  flake.nixosModules."container-tools-system" = {pkgs, ...}: {
    environment.systemPackages =
      (with pkgs; [
        docker
        docker-compose
        dockerfile-language-server
        docker-language-server
        hadolint
        podman
        podman-compose
        buildah
        skopeo
        distrobox
      ])
      ++ (with pkgs.tree-sitter-grammars; [
        tree-sitter-dockerfile
      ]);
  };
}
