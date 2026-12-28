{...}: {
  flake.nixosModules."databases-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # DATABASE / SQL CLIENTS
      # ================================================================

      dblab # Terminal database client
      harlequin # Terminal SQL IDE
      # iredis # Redis terminal client
      litecli # SQLite terminal client
      # mycli # MySQL / MariaDB terminal client
      pgcli # PostgreSQL terminal client
      rainfrog # Terminal database client
      usql # Universal SQL terminal client

      # gobang    # Terminal database client
    ];
  };
}
