{self, ...}: let
  inherit (self) nixosModules;
in {
  flake.nixosModules."krythos-system" = {
    imports = with nixosModules; [
      branding-core-system
      locale-core-system
      environment-base-system
      api-testing-cli-system
      cloud-cli-system
      databases-cli-system
      devops-cli-system
      networking-cli-system
      security-cli-system
      system-cli-system
      vcs-cli-system
      api-web-tui-system
      databases-tui-system
      editors-tui-system
      file-manager-tui-system
      git-dev-tui-system
      media-tui-system
      misc-tui-system
      networking-tui-system
      security-tui-system
      system-tui-system
      firewall-security-system
      polkit-security-system
      sudo-security-system
      apparmor-security-system
      auditd-security-system
      fail2ban-security-system
      security-tools-security-system
      networkmanager-networking-system
      dns-networking-system
      tailscale-networking-system
      wireguard-networking-system
      font-style-system
      theme-style-system
      docker-container-system
      gitea-server-system
      mail-server-system
      website-server-system
    ];

    # Host identity lives with the host system bundle.
    networking.hostName = "krythos";
  };
}
