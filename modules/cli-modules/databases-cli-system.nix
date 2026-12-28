{...}: {
  flake.nixosModules."databases-cli-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # Database CLI
      # ─────────────────────────────────────────────
      sqlite
      duckdb
      mongodb-tools
      postgresql

      # ─────────────────────────────────────────────
      # Data / serialization
      # ─────────────────────────────────────────────
      protobuf
      jq
      yq-go
    ];
  };
}
