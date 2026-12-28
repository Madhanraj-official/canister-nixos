{...}: {
  flake.nixosModules."purescript-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      purescript
      spago
    ];
  };
}
