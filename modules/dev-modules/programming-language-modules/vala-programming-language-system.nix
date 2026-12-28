{...}: {
  flake.nixosModules."vala-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      vala
      # vala-language-server
    ];
  };
}
