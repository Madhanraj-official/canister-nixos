{...}: {
  flake.nixosModules."wol-hw-system" = {pkgs, ...}: {
    # ================================================================
    # WAKE-ON-LAN
    # ================================================================

    # Enable Wake-on-LAN (`wol g`) on every physical Ethernet device.
    systemd.services.enable-wol = {
      description = "Enable Wake-on-LAN on physical Ethernet interfaces";
      wantedBy = ["multi-user.target"];
      after = ["network.target"];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = ''
        for iface in /sys/class/net/*; do
          [ -e "$iface/device" ] || continue
          name=$(basename "$iface")
          ${pkgs.ethtool}/bin/ethtool -s "$name" wol g || true
        done
      '';
    };

    environment.systemPackages = with pkgs; [
      ethtool
      wol
    ];
  };
}
