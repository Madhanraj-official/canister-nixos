{...}: {
  flake.nixosModules."hyprland-window-manager-system" = {pkgs, ...}: {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    services.displayManager.sessionPackages = [
      pkgs.canister-hyprland
    ];
    environment.systemPackages = with pkgs; [
      hyprlock
      hypridle
      hyprpaper
      hyprpicker
      hyprsunset
      hyprpolkitagent
      canister-hyprland
    ];
  };
}
