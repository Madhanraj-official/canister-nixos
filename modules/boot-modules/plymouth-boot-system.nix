{...}: {
  flake.nixosModules."plymouth-boot-system" = {pkgs, ...}: {
    # ================================================================
    # PLYMOUTH SPLASH
    # ================================================================

    boot.plymouth = {
      enable = true;
      theme = "lone";

      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = ["lone"];
        })
      ];
    };
  };
}
