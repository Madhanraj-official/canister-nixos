{...}: {
  flake.homeModules = {
    "hyprland-config-realm" = {pkgs, ...}: {
      # wayland.windowManager.hyprland = {
      #   enable = true;

      #   systemd.enable = false;

      #   plugins = [
      #     # inputs.gloview.packages.${pkgs.stdenv.hostPlatform.system}.gloview
      #   ];
      # };

      home.packages = with pkgs; [
        hyprlock
        hypridle
        hyprpaper
        hyprpicker
        hyprsunset
        hyprpolkitagent
      ];
    };
  };
}
