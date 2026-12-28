{...}: {
  flake.nixosModules."nim-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      nim
      nimlsp
      nimble
    ];
  };
}
