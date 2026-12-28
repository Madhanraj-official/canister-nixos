{...}: {
  flake.nixosModules."ansible-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      ansible
      ansible-language-server
      ansible-lint
    ];
  };
}
