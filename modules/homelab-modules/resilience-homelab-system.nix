{...}: {
  flake.nixosModules."resilience-homelab-system" = {lib, ...}: let
    units = [
      # Front door
      "caddy"

      # Cloud and storage
      "syncthing"
      "immich-server"
      "immich-machine-learning"
      "redis-immich"
      "vaultwarden"

      # Media
      "jellyfin"
      "navidrome"

      # Development
      "gitea"

      # Networking and security
      "adguardhome"
      "headscale"

      # Monitoring
      "beszel-hub"
      "beszel-agent"
      "homepage-dashboard"

      # Productivity
      "paperless-web"
      "paperless-consumer"
      "paperless-scheduler"
      "paperless-task-queue"
      "postgresql"
      "redis-paperless"
      "memos"
      "actual"

      # Automation
      "home-assistant"

      # Downloads
      "aria2"
    ];
  in {
    systemd.services = lib.genAttrs units (name: {
      unitConfig.StartLimitIntervalSec = lib.mkForce "0";

      serviceConfig = {
        Restart = lib.mkForce "always";
        RestartSec = lib.mkForce "5s";
      };
    });
  };
}
