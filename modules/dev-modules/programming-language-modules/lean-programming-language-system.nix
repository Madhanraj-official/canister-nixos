{...}: {
  flake.nixosModules."lean-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      lean4
    ];
  };
}
