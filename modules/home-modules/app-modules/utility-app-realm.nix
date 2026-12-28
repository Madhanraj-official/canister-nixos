{...}: {
  flake.homeModules = {
    "utility-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # ─────────────────────────────────────────────
        # File manager / archives
        # ─────────────────────────────────────────────
        nemo
        file-roller
        p7zip
        unzip
        unrar
        qbittorrent
        parabolic
        mission-center

        # ─────────────────────────────────────────────
        # Clipboard / screenshots
        # ─────────────────────────────────────────────
        copyq
        flameshot
        wl-clipboard
        grim
        slurp

        # ─────────────────────────────────────────────
        # Storage / disk
        # ─────────────────────────────────────────────
        baobab
        gparted
        czkawka

        # ─────────────────────────────────────────────
        # System monitoring
        # ─────────────────────────────────────────────
        gnome-system-monitor
        fastfetch
        btop

        # ─────────────────────────────────────────────
        # Fonts
        # ─────────────────────────────────────────────
        font-manager
        fontforge

        # ─────────────────────────────────────────────
        # Password managers
        # ─────────────────────────────────────────────
        bitwarden-desktop
        keepassxc

        # ─────────────────────────────────────────────
        # Calendar / weather / clock
        # ─────────────────────────────────────────────
        gnome-calendar
        gnome-weather
        gnome-clocks

        # ─────────────────────────────────────────────
        # OCR
        # ─────────────────────────────────────────────
        # tesseract
        # tesseract-data.eng

        # ─────────────────────────────────────────────
        # Audio
        # ─────────────────────────────────────────────
        pavucontrol

        # ─────────────────────────────────────────────
        # Terminal
        # ─────────────────────────────────────────────
        wezterm
        kitty
        foot

        # ─────────────────────────────────────────────
        # Theming
        # ─────────────────────────────────────────────
        themix-gui
      ];
    };
  };
}
