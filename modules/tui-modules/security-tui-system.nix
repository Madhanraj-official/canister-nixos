{...}: {
  flake.nixosModules."security-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # SECURITY / NETWORK TUI
      # ================================================================

      aircrack-ng # Wireless security auditing
      kismet # Wireless/network monitoring
      # legba # Network authentication testing
      metasploit # Penetration testing framework
      mitmproxy # HTTP/HTTPS interception proxy
      nmap # Network scanner
      rustscan # Fast port scanner
    ];
  };
}
