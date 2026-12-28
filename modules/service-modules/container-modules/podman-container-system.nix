{...}: {
  flake.nixosModules."podman-container-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # PODMAN
    # ================================================================

    virtualisation.containers.enable = true;

    virtualisation.podman = {
      enable = true;

      # Provide a `docker` CLI/socket compatibility layer.
      dockerCompat = lib.mkDefault true;

      defaultNetwork.settings = {
        dns_enabled = true;
      };
    };

    # ================================================================
    # TOOLING
    # ================================================================

    environment.systemPackages = with pkgs; [
      podman-tui
      podman-compose
      skopeo
    ];
  };
}
