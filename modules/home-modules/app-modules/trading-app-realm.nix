{...}: {
  flake.homeModules = {
    "trading-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        tradingview
      ];
    };
  };
}
