{...}: {
  flake.nixosModules."sddm-login-manager-system" = {pkgs, ...}: {
    # ================================================================
    # DISPLAY MANAGER
    # ================================================================

    services.displayManager = {
      # Boot into the Wayland Hyprland session by default. A login manager
      # owns this choice; compositor modules only provide mkDefault values.
      defaultSession = "hyprland";

      sddm = {
        enable = true;

        # Run SDDM on Wayland with the Hyprland compositor.
        wayland.enable = true;

        settings = {
          General = {
            Numlock = "on";
            HaltCommand = "${pkgs.systemd}/bin/systemctl poweroff";
            RebootCommand = "${pkgs.systemd}/bin/systemctl reboot";
          };

          Theme = {
            CursorTheme = "Adwaita";
            EnableAvatars = true;
          };

          Users = {
            Maximum = 1;
            HideShells = "";
            HideUsers = "guest";
          };
        };
      };
    };

    # ================================================================
    # SDDM / QYLOCK THEMING
    # ================================================================

    environment.systemPackages = with pkgs; [
      # Qt5 fallback for legacy SDDM themes.
      qt5.qtgraphicaleffects

      # Qt6 stack used by the Qylock / Quickshell lock screen.
      qt6.qtbase
      qt6.qtdeclarative
      qt6.qt5compat
      qt6.qtsvg
      qt6.qtwayland
    ];

    programs.qylock = {
      enable = true;
      theme = "pixel-night-city";

      themeOptions = {
        terraria.backgroundMode = "time";
        Genshin.backgroundMode = "time";
        clockwork.orbital = {
          themeMode = "dark";
          enableWindup = true;
        };
        osu.gameMode = "menu";
      };
    };
  };
}
