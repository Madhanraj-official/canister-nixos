{...}: {
  flake.homeModules = {
    "system-tools-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # ─────────────────────────────────────────────
        # Hardware / system information
        # ─────────────────────────────────────────────
        hardinfo2
        inxi
        hwinfo
        lshw
        pciutils
        usbutils
        dmidecode
        lm_sensors
        smartmontools

        # ─────────────────────────────────────────────
        # Network management
        # ─────────────────────────────────────────────
        networkmanagerapplet
        # nm-tray
        blueman

        # ─────────────────────────────────────────────
        # Display / graphics
        # ─────────────────────────────────────────────
        arandr
        wlr-randr
        kanshi

        # ─────────────────────────────────────────────
        # Audio
        # ─────────────────────────────────────────────
        pavucontrol
        pwvucontrol
        helvum

        # ─────────────────────────────────────────────
        # Disk / storage
        # ─────────────────────────────────────────────
        gparted
        baobab
        ncdu
        dust
        smartmontools

        # ─────────────────────────────────────────────
        # System monitoring
        # ─────────────────────────────────────────────
        btop
        htop
        iotop
        iftop
        nmon

        # ─────────────────────────────────────────────
        # Process / system utilities
        # ─────────────────────────────────────────────
        lsof
        strace
        sysstat

        # ─────────────────────────────────────────────
        # Backup / snapshots
        # ─────────────────────────────────────────────
        timeshift
      ];
    };
  };
}
