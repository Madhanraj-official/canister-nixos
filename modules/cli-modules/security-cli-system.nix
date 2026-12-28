{...}: {
  flake.nixosModules."security-cli-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # Network / port scanning
      # ─────────────────────────────────────────────
      nmap
      masscan
      rustscan
      naabu

      # ─────────────────────────────────────────────
      # Web security
      # ─────────────────────────────────────────────
      nikto
      nuclei
      testssl

      # ─────────────────────────────────────────────
      # Web discovery / fuzzing
      # ─────────────────────────────────────────────
      ffuf
      feroxbuster
      gobuster

      # ─────────────────────────────────────────────
      # SQL / application security
      # ─────────────────────────────────────────────
      sqlmap

      # ─────────────────────────────────────────────
      # Authentication / password auditing
      # ─────────────────────────────────────────────
      hydra
      john
      hashcat
      hashid

      # ─────────────────────────────────────────────
      # Reconnaissance / attack-surface discovery
      # ─────────────────────────────────────────────
      httpx
      subfinder
      amass
      dnsx
    ];
  };
}
