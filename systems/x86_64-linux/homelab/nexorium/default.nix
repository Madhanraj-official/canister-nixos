{
  self,
  lib,
  ...
}: let
  inherit (self) nixosModules;
in {
  flake.nixosModules."nexorium-system" = {
    imports = with nixosModules; [
      branding-core-system
      locale-core-system
      environment-base-system

      api-testing-cli-system
      cloud-cli-system
      databases-cli-system
      devops-cli-system
      networking-cli-system
      security-cli-system
      system-cli-system
      vcs-cli-system

      api-web-tui-system
      databases-tui-system
      editors-tui-system
      file-manager-tui-system
      git-dev-tui-system
      media-tui-system
      misc-tui-system
      networking-tui-system
      security-tui-system
      system-tui-system

      firewall-security-system
      polkit-security-system
      sudo-security-system
      apparmor-security-system
      auditd-security-system
      fail2ban-security-system
      security-tools-security-system

      networkmanager-networking-system
      dns-networking-system
      tailscale-networking-system

      font-style-system
      theme-style-system

      docker-container-system

      caddy-homelab-system

      # Restart every long-lived homelab unit after a crash or unexpected exit.
      resilience-homelab-system

      # Server apps: one systemd-nspawn container per service, declared with
      # the `nixda.zones` schema. Caddy stays on the host and reaches the
      # containers over the 10.100.20.0/24 veth zone.
      nixda-stack-homelab-system

      # Beszel agent stays on the host so it reports host metrics. The hub
      # runs in the nspawn zone and connects back over its veth.
      beszel-agent-homelab-system
    ];

    # Host identity lives with the host system bundle.
    networking.hostName = "nexorium";

    # Only Caddy (80/443) and explicitly opened non-web ports (SSH,
    # Syncthing transfer, KDE Connect, Tailscale) are reachable from the
    # tailnet. Backends stay loopback-only, so every web request is forced
    # through Caddy instead of hitting a service port directly.
    networking.firewall.trustedInterfaces = lib.mkForce [
      "lo"
      "docker0"
      "podman0"
      "virbr0"
      "virbr1"
    ];
  };
}
