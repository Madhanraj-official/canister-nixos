{...}: {
  flake.nixosModules."nextcloud-homelab-system" = {pkgs, ...}: {
    # ================================================================
    # NEXTCLOUD
    # ================================================================

    services.nextcloud = {
      enable = true;

      # Serve the same name Caddy publishes so generated URLs and the
      # `trusted_domains` entry match the request Host header.
      hostName = "cloud.home.arpa";

      # Nixpkgs no longer defaults to a supported Nextcloud major.
      package = pkgs.nextcloud33;

      # Self-contained SQLite database.
      config.dbtype = "sqlite";

      settings = {
        trusted_domains = [
          "cloud.home.arpa"
          "localhost"
        ];

        # Caddy terminates the client connection over plain HTTP (Tailscale
        # encrypts the wire), so generated URLs must not claim HTTPS.
        overwriteprotocol = "http";
        default_phone_region = "IN";

        # Disable public link uploads by default.
        shareapi_allow_public_upload = false;
      };
    };

    # Nextcloud declares an nginx virtual host on port 80 by default. Move it
    # to loopback so Caddy can own 80/443 and proxy `cloud.home.arpa`.
    services.nginx.enable = true;

    services.nginx.virtualHosts."cloud.home.arpa".listen = [
      {
        addr = "127.0.0.1";
        port = 8081;
        ssl = false;
      }
    ];
  };
}
