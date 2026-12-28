{...}: {
  flake.nixosModules."gitea-server-system" = {pkgs, ...}: {
    # ================================================================
    # GITEA
    # ================================================================

    services.gitea = {
      enable = true;

      # SQLite keeps the service self-contained.
      database.type = "sqlite3";

      settings = {
        server = {
          HTTP_ADDR = "127.0.0.1";
          HTTP_PORT = 3000;
          ROOT_URL = "http://gitea.local:3000/";
        };

        service = {
          DISABLE_REGISTRATION = true;
          REQUIRE_SIGNIN_VIEW = true;
        };

        repository.DEFAULT_BRANCH = "main";

        security.INSTALL_LOCK = true;

        other.SHOW_FOOTER_VERSION = false;
      };
    };

    environment.systemPackages = with pkgs; [
      gitea
      git
    ];
  };
}
