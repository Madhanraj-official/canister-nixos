{...}: {
  flake.nixosModules."crystal-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      crystal
      crystalline
    ];
  };
}
