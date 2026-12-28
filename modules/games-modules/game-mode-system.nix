{...}: {
  flake.nixosModules."game-mode-system" = {pkgs, ...}: {
    programs.gamemode.enable = true;

    environment.systemPackages = with pkgs; [
      gamescope
    ];
  };
}
