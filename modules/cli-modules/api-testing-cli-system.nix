{...}: {
  flake.nixosModules."api-testing-cli-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # API / protocol testing
      # ─────────────────────────────────────────────
      grpcurl
      websocat
      curlie

      # ─────────────────────────────────────────────
      # Load / stress testing
      # ─────────────────────────────────────────────
      k6
      vegeta
      hey
      wrk
      oha
      siege

      # ─────────────────────────────────────────────
      # Apache HTTP benchmarking
      # ─────────────────────────────────────────────
      apacheHttpd
    ];
  };
}
