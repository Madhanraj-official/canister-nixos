{...}: {
  flake.homeModules = {
    "proton-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        proton-pass
        # proton-vpn
        proton-authenticator
      ];
    };
  };
}
