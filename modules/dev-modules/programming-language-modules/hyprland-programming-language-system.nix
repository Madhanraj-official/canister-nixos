{...}: {
  flake.nixosModules."hyprland-programming-language-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      hyprls
    ];
  };
}
