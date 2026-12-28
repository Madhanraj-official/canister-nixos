{...}: {
  flake.nixosModules."website-server-system" = {pkgs, ...}: {
    # ================================================================
    # NGINX
    # ================================================================

    services.nginx = {
      enable = true;

      recommendedTlsSettings = true;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;
      recommendedProxySettings = true;

      # Local metrics endpoint.
      statusPage = true;

      virtualHosts."_" = {
        default = true;
        root = "/var/www/site";

        locations = {
          "/".tryFiles = "$uri $uri/ /index.html";

          "/healthz".return = "200 'ok'";
        };
      };
    };

    # ================================================================
    # WEBROOT
    # ================================================================

    systemd.tmpfiles.rules = [
      "d /var/www/site 0755 root root -"
    ];

    environment.systemPackages = with pkgs; [
      nginx
      curl
    ];
  };
}
