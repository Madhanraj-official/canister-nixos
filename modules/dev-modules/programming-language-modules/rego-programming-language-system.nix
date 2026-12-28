{...}: {
  flake.nixosModules."rego-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      regal
    ];
  };
}
