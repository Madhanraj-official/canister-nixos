{...}: {
  flake.nixosModules."locale-core-system" = {pkgs, ...}: {
    # ================================================================
    # TIME
    # ================================================================

    time = {
      timeZone = "Asia/Kolkata";

      # Keep the hardware clock in UTC (avoids DST/dual-boot drift).
      hardwareClockInLocalTime = false;
    };

    # ================================================================
    # LOCALE
    # ================================================================

    i18n = {
      defaultLocale = "en_US.UTF-8";

      extraLocales = [
        "es_VE.UTF-8/UTF-8"
      ];

      extraLocaleSettings = {
        LC_CTYPE = "en_US.UTF-8";
        LC_MESSAGES = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_ADDRESS = "es_VE.UTF-8";
        LC_MEASUREMENT = "es_VE.UTF-8";
        LC_MONETARY = "es_VE.UTF-8";
        LC_NAME = "es_VE.UTF-8";
        LC_PAPER = "es_VE.UTF-8";
        LC_TELEPHONE = "es_VE.UTF-8";
        LC_TIME = "es_VE.UTF-8";
        LC_COLLATE = "es_VE.UTF-8";
      };
    };
    # ================================================================
    # CONSOLE
    # ================================================================

    console = {
      font = "Lat2-Terminus16";
      packages = [pkgs.terminus_font];
    };

    # ================================================================
    # FONTS
    # ================================================================

    fonts = {
      fontDir.enable = true;

      packages = with pkgs; [
        dejavu_fonts
        liberation_ttf
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
        terminus_font
        adwaita-fonts
      ];
    };
  };
}
