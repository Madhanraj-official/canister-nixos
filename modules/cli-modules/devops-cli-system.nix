{...}: {
  flake.nixosModules."devops-cli-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # Containers
      # ─────────────────────────────────────────────
      docker
      docker-compose

      podman
      podman-compose
      buildah
      skopeo

      # ─────────────────────────────────────────────
      # Kubernetes
      # ─────────────────────────────────────────────
      kubectl
      kubernetes-helm
      k3s
      nomad-pack

      # ─────────────────────────────────────────────
      # Infrastructure as Code
      # ─────────────────────────────────────────────
      terraform
      packer

      # ─────────────────────────────────────────────
      # Automation
      # ─────────────────────────────────────────────
      ansible

      # ─────────────────────────────────────────────
      # VM / development environments
      # ─────────────────────────────────────────────
      vagrant
      distrobox

      # ─────────────────────────────────────────────
      # Reproducible development environments
      # ─────────────────────────────────────────────
      # devenv
      devbox
      direnv
    ];
  };
}
