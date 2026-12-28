{...}: {
  flake.nixosModules."docker-container-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # DOCKER DAEMON
    # ================================================================

    virtualisation.docker = {
      enable = true;
      enableOnBoot = true;

      autoPrune = {
        enable = true;
        dates = "weekly";
        flags = ["--all"];
      };

      daemon.settings = {
        log-driver = "json-file";
        log-opts = {
          max-size = "10m";
          max-file = "3";
        };

        features.buildkit = true;
      };
    };

    # Docker and Podman's Docker-compatibility socket cannot coexist.
    virtualisation.podman.dockerCompat = lib.mkForce false;

    # ================================================================
    # TOOLING
    # ================================================================

    environment.systemPackages = with pkgs; [
      docker-compose
      lazydocker
    ];
  };
}
