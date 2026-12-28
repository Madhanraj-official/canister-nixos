# Design notes:
#   * The id selects the container address: 10.100.20.<id>.
#   * Containers use `privateNetwork = true` with a host/veth pair (no VLAN
#     trunk and no bridge are required), so the current NetworkManager host
#     keeps working unchanged.
#   * The host owns Caddy, Tailscale and the firewall. Caddy proxies
#     10.100.20.<id>:<port>; the zone itself is not reachable from the LAN.
#   * Secrets are bind-mounted read-only from `/run/secrets`, so services keep
#     using the same `/run/secrets/<name>` paths as before.
#   * Non-web ports that must be reachable from the LAN/tailnet (Syncthing)
#     are forwarded with systemd-nspawn's `forwardPorts`.
#
# Address map:
#   10  syncthing         8384     (22000/tcp+udp, 21027/udp forwarded)
#   11  immich            2283
#   12  vaultwarden       8222
#   13  jellyfin          8096
#   14  navidrome         4533
#   15  gitea             3003
#   16  adguard           3000
#   17  headscale         8080
#   18  beszel-hub        8090
#   20  homepage          8082
#   21  paperless         28981
#   22  memos             5230
#   23  actual            3007
#   24  home-assistant    8123
#   25  aria2             6800
{

  ...
}: {
  flake.nixosModules."nixda-stack-homelab-system" = {
    inputs,
    self,
    config,
    lib,
    pkgs,
    ...
  }: let
    zoneName = "private";
    subnet = "10.100.20";
    hostAddress = "${subnet}.254";

    services = config.nixda.zones.${zoneName}.services;

    # `nixos-containers.nix` copies the host's `/etc/resolv.conf` into the
    # container root before every start. On this host that file points at
    # systemd-resolved's stub on 127.0.0.53, which is meaningless inside the
    # container's private network namespace. Bind a static resolver file over
    # it instead of relying on `environment.etc`, which the copy would win
    # against.
    containerResolvConf = pkgs.writeText "nixda-zone-resolv.conf" ''
      nameserver 1.1.1.1
      nameserver 9.9.9.9
    '';

    # systemd-nspawn `--port` forwards. Only ports that cannot go through
    # Caddy are listed here.
    forwardedPorts = {
      syncthing = [
        {
          protocol = "tcp";
          hostPort = 22000;
          containerPort = 22000;
        }
        {
          protocol = "udp";
          hostPort = 22000;
          containerPort = 22000;
        }
        {
          protocol = "udp";
          hostPort = 21027;
          containerPort = 21027;
        }
      ];
    };

    mkContainer = name: service: let
      native = service.runtime.native;
      address = "${subnet}.${toString service.id}";
    in {
      autoStart = true;
      privateNetwork = true;
      hostAddress = hostAddress;
      localAddress = address;

      forwardPorts = forwardedPorts.${name} or [];

      # `runtime.native.volumes` uses the nixda "host:container" format.
      bindMounts =
        lib.listToAttrs (map (
            volume: let
              parts = lib.splitString ":" volume;
            in {
              name = builtins.elemAt parts 1;
              value = {
                hostPath = builtins.elemAt parts 0;
                isReadOnly = false;
              };
            }
          )
          native.volumes)
        // {
          "/run/secrets" = {
            hostPath = "/run/secrets";
            isReadOnly = true;
          };

          "/etc/resolv.conf" = {
            hostPath = toString containerResolvConf;
            isReadOnly = true;
          };
        };

      config = {...}: {
        imports = [
          native.configuration
          self.nixosModules.resilience-homelab-system
        ];

        system.stateVersion = "24.11";
        nixpkgs.config.allowUnfree = true;

        networking = {
          defaultGateway = hostAddress;
          firewall.allowedTCPPorts = service.ports;
          # Keep the container from rewriting the bind-mounted resolv.conf.
          resolvconf.enable = false;
        };
      };
    };
  in {
    imports = with self.nixosModules;[
      inputs.nixda-stack.nixosModules.zones
      syncthing-homelab-system
      immich-homelab-system
      vaultwarden-homelab-system
      jellyfin-homelab-system
      navidrome-homelab-system
      gitea-homelab-system
      adguard-homelab-system
      headscale-homelab-system
      beszel-hub-homelab-system
      homepage-homelab-system
      paperless-homelab-system
      memos-homelab-system
      actual-budget-homelab-system
      home-assistant-homelab-system
      aria2-homelab-system
    ];

    nixda.zones.${zoneName} = {
      vlan = 20;
      subnet = subnet;
      # Present so the schema's zone option does not pull in the stock
      # nixda proxy defaults. The host runs its own Caddy module.
      startPort = 40000;
    };

    containers = lib.mapAttrs mkContainer services;

    # systemd-nspawn units already restart on failure; force `always` so a
    # clean/unexpected exit comes back too, and disable the restart-rate
    # limit. This mirrors `resilience-homelab-system` for the service units
    # inside the containers.
    systemd.services = lib.genAttrs (map (name: "container@${name}") (lib.attrNames services)) (_: {
      unitConfig.StartLimitIntervalSec = lib.mkForce 0;

      serviceConfig = {
        Restart = lib.mkForce "always";
        RestartSec = lib.mkForce "5s";
      };
    });

    assertions = [
      {
        assertion = lib.all (service: service.runtime.native != null) (lib.attrValues services);
        message = "nixda-stack-homelab-system: every homelab service must declare runtime.native";
      }
    ];

    # Egress for the private zone. `internalIPs` masquerades the container
    # subnet to the host uplink without pinning a specific external interface.
    networking.nat = {
      enable = true;
      internalIPs = ["${subnet}.0/24"];
    };

    # The secret directory is created before any container starts. sops-nix /
    # agenix can populate the individual files later.
    systemd.tmpfiles.rules = [
      "d /run/secrets 0700 root root -"
    ];

    # `--port` forwards are implemented by systemd-nspawn on the host side, so
    # the host firewall must admit them. Only Syncthing needs this; every web
    # service is reached by Caddy over the veth.
    networking.firewall = {
      allowedTCPPorts = [22000];
      allowedUDPPorts = [21027 22000];
    };

    # The hub container talks to the host-side Beszel agent over the host end
    # of its veth pair. No other interface may reach the agent port.
    networking.firewall.interfaces."ve-beszel-hub".allowedTCPPorts = [45876];
  };
}
