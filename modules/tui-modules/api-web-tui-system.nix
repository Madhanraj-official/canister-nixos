{...}: {
  flake.nixosModules."api-web-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # API / HTTP CLIENTS
      # ================================================================

      posting # Terminal API client
      xh # Fast HTTP client

      # wuzz       # Interactive HTTP inspector
      # http-prompt # Interactive HTTP client
    ];
  };
}
