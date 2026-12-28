{...}: {
  flake.nixosModules."thunar-app-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ─────────────────────────────────────────────
      # File manager
      # ─────────────────────────────────────────────
      thunar

      # ─────────────────────────────────────────────
      # Thunar plugins
      # ─────────────────────────────────────────────
      thunar-volman
      thunar-vcs-plugin
      thunar-archive-plugin
      thunar-shares-plugin
      thunar-dropbox-plugin
      thunar-media-tags-plugin
    ];
  };
}
