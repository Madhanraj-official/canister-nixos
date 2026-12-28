{...}: {
  flake.nixosModules."cobol-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      gnucobol
    ];
  };
}
