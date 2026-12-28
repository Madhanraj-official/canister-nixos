{...}: {
  flake.nixosModules."cloud-cli-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # Cloud CLIs
      # ─────────────────────────────────────────────
      awscli2
      azure-cli
      google-cloud-sdk
      # oci-cli
      doctl
      flyctl
      hcloud

      # ─────────────────────────────────────────────
      # Kubernetes / OS management
      # ─────────────────────────────────────────────
      talosctl
      kubectl
      kubectx
      kubernetes-helm
      k9s

      # ─────────────────────────────────────────────
      # GitOps
      # ─────────────────────────────────────────────
      argocd
      fluxcd

      # ─────────────────────────────────────────────
      # Infrastructure as Code
      # ─────────────────────────────────────────────
      terraform
      opentofu
      terragrunt

      # ─────────────────────────────────────────────
      # Configuration management
      # ─────────────────────────────────────────────
      ansible
      ansible-lint

      # ─────────────────────────────────────────────
      # Secrets
      # ─────────────────────────────────────────────
      sops
      age

      # ─────────────────────────────────────────────
      # Containers
      # ─────────────────────────────────────────────
      podman
      skopeo
      crane

      # ─────────────────────────────────────────────
      # Remote administration
      # ─────────────────────────────────────────────
      openssh
      rsync
    ];
  };
}
