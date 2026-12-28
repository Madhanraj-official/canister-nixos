{...}: {
  flake.nixosModules."caddy-homelab-system" = {pkgs, ...}: {
    services.caddy = {
      enable = true;

      # Opens TCP 80 and 443. Only Caddy should ever own these ports.
      openFirewall = true;

      globalConfig = ''
        auto_https off
      '';

      virtualHosts = {
        # ------------------------------------------------------------------
        # Cloud, files and photos
        # ------------------------------------------------------------------
        "photos.home.arpa".extraConfig = "reverse_proxy 10.100.20.11:2283";

        "vault.home.arpa" = {
          serverAliases = ["vault.ip"];
          extraConfig = "reverse_proxy 10.100.20.12:8222";
        };

        "sync.home.arpa" = {
          serverAliases = ["drive.ip"];
          extraConfig = "reverse_proxy 10.100.20.10:8384";
        };

        # ------------------------------------------------------------------
        # Media
        # ------------------------------------------------------------------
        "media.home.arpa" = {
          # `media.ip` and `entertainment.ip` both point at Jellyfin.
          serverAliases = ["media.ip" "entertainment.ip"];
          extraConfig = "reverse_proxy 10.100.20.13:8096";
        };

        "music.home.arpa" = {
          serverAliases = ["music.ip"];
          extraConfig = "reverse_proxy 10.100.20.14:4533";
        };

        # ------------------------------------------------------------------
        # Development
        # ------------------------------------------------------------------
        "git.home.arpa" = {
          serverAliases = ["git.ip"];
          extraConfig = "reverse_proxy 10.100.20.15:3003";
        };

        # ------------------------------------------------------------------
        # Networking and security
        # ------------------------------------------------------------------
        "adguard.home.arpa" = {
          serverAliases = ["dns.ip"];
          extraConfig = "reverse_proxy 10.100.20.16:3000";
        };

        "headscale.home.arpa".extraConfig = "reverse_proxy 10.100.20.17:8080";

        # ------------------------------------------------------------------
        # Monitoring and dashboards
        # ------------------------------------------------------------------
        "dash.home.arpa" = {
          serverAliases = ["dashboard.ip"];
          extraConfig = "reverse_proxy 10.100.20.20:8082";
        };

        "beszel.home.arpa" = {
          # `moniter.ip` is kept as an alias for the originally requested name.
          serverAliases = ["monitor.ip" "moniter.ip"];
          extraConfig = "reverse_proxy 10.100.20.18:8090";
        };

        # ------------------------------------------------------------------
        # Documents and productivity
        # ------------------------------------------------------------------
        "docs.home.arpa" = {
          serverAliases = ["docs.ip"];
          extraConfig = "reverse_proxy 10.100.20.21:28981";
        };

        "memos.home.arpa" = {
          serverAliases = ["notes.ip"];
          extraConfig = "reverse_proxy 10.100.20.22:5230";
        };

        "budget.home.arpa" = {
          serverAliases = ["finance.ip"];
          extraConfig = "reverse_proxy 10.100.20.23:3007";
        };

        # ------------------------------------------------------------------
        # Smart home
        # ------------------------------------------------------------------
        "home.home.arpa" = {
          serverAliases = ["home.ip"];
          extraConfig = "reverse_proxy 10.100.20.24:8123";
        };

        # ------------------------------------------------------------------
        # Downloads: AriaNg static UI + aria2 JSON-RPC on the same origin
        # ------------------------------------------------------------------
        "downloads.home.arpa" = {
          serverAliases = ["downloader.ip"];
          extraConfig = ''
            handle /jsonrpc {
              reverse_proxy 10.100.20.25:6800
            }

            handle {
              root * ${pkgs.ariang}/share/ariang
              file_server
            }
          '';
        };
      };
    };
  };
}
