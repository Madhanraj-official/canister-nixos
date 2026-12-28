{...}: {
  flake.nixosModules."wireguard-networking-system" = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.myconfig.wireguard;
  in {
    # ================================================================
    # OPTIONS
    # ================================================================

    options.myconfig.wireguard = {
      enable = lib.mkEnableOption "the WireGuard VPN client profile";

      interface = lib.mkOption {
        type = lib.types.str;
        default = "wg0";
        description = "WireGuard interface name.";
      };

      address = lib.mkOption {
        type = lib.types.str;
        default = "10.200.0.2/24";
        description = "Address assigned to the WireGuard interface.";
      };

      privateKeyFile = lib.mkOption {
        type = lib.types.str;
        default = "/var/lib/wireguard/wg0.key";
        description = "Path to the interface private key.";
      };

      peer = {
        publicKey = lib.mkOption {
          type = lib.types.str;
          default = "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
          description = "Public key of the remote peer.";
        };

        endpoint = lib.mkOption {
          type = lib.types.str;
          default = "vpn.example.com:51820";
          description = "Remote peer endpoint.";
        };

        allowedIPs = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = ["10.200.0.0/24"];
          description = "IP ranges routed through the tunnel.";
        };
      };
    };

    # ================================================================
    # CONFIG
    # ================================================================

    config = lib.mkIf cfg.enable {
      networking.wireguard.interfaces.${cfg.interface} = {
        ips = [cfg.address];

        privateKeyFile = cfg.privateKeyFile;
        generatePrivateKeyFile = true;

        peers = [
          {
            publicKey = cfg.peer.publicKey;
            endpoint = cfg.peer.endpoint;
            allowedIPs = cfg.peer.allowedIPs;

            # Keep NAT mappings alive on mobile networks.
            persistentKeepalive = 25;
          }
        ];
      };

      networking.firewall.allowedUDPPorts = [51820];

      environment.systemPackages = [pkgs.wireguard-tools];
    };
  };
}
