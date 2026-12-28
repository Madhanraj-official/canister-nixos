{...}: {
  flake.nixosModules."networkmanager-networking-system" = {
    lib,
    pkgs,
    ...
  }: {
    # ================================================================
    # NETWORKMANAGER
    # ================================================================

    networking.networkmanager = {
      enable = true;

      # VPN / connection editors.
      plugins = with pkgs; [
        networkmanager-openvpn
        networkmanager-openconnect
        networkmanager-l2tp
        networkmanager-strongswan
      ];

      # Sensible defaults for every new connection.
      connectionConfig = {
        "connection.mdns" = 2; # resolve .local names
        "ipv6.ip6-privacy" = 2; # prefer temporary addresses
        "ethernet.cloned-mac-address" = lib.mkForce "stable";
        "wifi.cloned-mac-address" = lib.mkForce "stable";
      };

      # Connectivity checking without leaking to the default captive
      # portal endpoint.
      settings.connectivity = {
        uri = "http://connectivity-check.ubuntu.com/";
        interval = 300;
      };
    };

    # ================================================================
    # TOOLS
    # ================================================================

    environment.systemPackages = with pkgs; [
      networkmanagerapplet
      nmap
      mtr
    ];
  };
}
