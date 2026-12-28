{...}: {
  flake.nixosModules."common-window-manager-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # X / WAYLAND SESSION BASELINE
    # ================================================================

    services.xserver.enable = lib.mkDefault true;

    environment.sessionVariables = {
      XDG_DATA_DIRS = [
        "$HOME/.local/share"
        "$HOME/.local/share/applications"
        "$HOME/.local/share/flatpak/exports/share"
        "/var/lib/flatpak/exports/share"
        "/usr/local/share"
        "/usr/share"
      ];

      # Make Qt applications respect the Wayland portal theme.
      QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    };

    # ================================================================
    # XDG DESKTOP PORTALS
    # ================================================================

    xdg.portal = {
      enable = true;

      extraPortals = with pkgs; [
        xdg-desktop-portal-hyprland
        xdg-desktop-portal-gtk
      ];

      config.common.default = ["hyprland" "gtk"];
    };

    # ================================================================
    # COMMON DESKTOP PACKAGES
    # ================================================================

    environment.systemPackages = with pkgs; [
      # Wayland
      wayland
      wayland-utils
      wayland-protocols
      uwsm

      # Desktop / XDG
      xdg-utils
      xdg-user-dirs
      xdg-desktop-portal
      xdg-desktop-portal-gtk
      xdg-desktop-portal-hyprland

      # Clipboard
      wl-clipboard
      cliphist

      # Launchers / bar
      waybar
      fuzzel
      rofi

      # Screenshot / recording
      grim
      slurp
      swappy

      # Wallpaper
      awww
      mpvpaper

      # Notifications
      libnotify

      # Audio controls
      pavucontrol
      playerctl
      (pkgs.writeShellScriptBin "pactl" ''
        exec ${pkgs.wireplumber}/bin/wpctl "$@"
      '')

      # Network / Bluetooth
      networkmanagerapplet
      blueman

      # File management
      udiskie
      gvfs

      # Hardware
      brightnessctl
      wev

      # Qt / theming used by portals and polkit agents
      qt6.qtbase
      qt6.qtwayland

      # common tilling wm shell for hyprland sway niri
      noctalia
    ];

    # ================================================================
    # APPIMAGE INTEGRATION
    # ================================================================

    programs.appimage.enable = true;
    programs.appimage.binfmt = true;
  };
}
