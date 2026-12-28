{...}: {
  flake.nixosModules."mail-server-system" = {
    config,
    pkgs,
    ...
  }: {
    # ================================================================
    # POSTFIX (SMTP, LOOPBACK ONLY)
    # ================================================================

    services.postfix = {
      enable = true;

      settings.main = {
        myhostname = "mail.local";
        mydestination = [
          "mail.local"
          "localhost"
        ];

        # Local delivery only; open SMTP requires explicit configuration.
        inet_interfaces = "loopback-only";

        message_size_limit = 52428800;
      };
    };

    # ================================================================
    # DOVECOT (IMAP / LMTP)
    # ================================================================

    services.dovecot2 = {
      enable = true;

      # Use the current Dovecot release instead of the older, insecure
      # 2.3 series.
      package = pkgs.dovecot_2_4;

      settings = {
        # Keep the configuration/storage format in sync with the
        # selected Dovecot package.
        dovecot_config_version = config.services.dovecot2.package.version;
        dovecot_storage_version = config.services.dovecot2.package.version;

        protocols = {
          imap = true;
          lmtp = true;
        };

        mail_location = "maildir:~/Maildir";

        "namespace inbox" = {
          inbox = true;
          separator = "/";
        };
      };
    };

    # ================================================================
    # TOOLING
    # ================================================================

    environment.systemPackages = with pkgs; [
      postfix
      dovecot
    ];
  };
}
