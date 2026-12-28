{...}: {
  flake.nixosModules."kcl-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      kcl-language-server
    ];
  };
}
