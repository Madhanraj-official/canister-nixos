{...}: {
  flake.nixosModules."ada-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      gnat
    ];
  };
}
