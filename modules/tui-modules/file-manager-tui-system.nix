{...}: {
  flake.nixosModules."file-manager-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # TERMINAL / CLI FILE MANAGERS
      # ================================================================

      broot # Interactive directory navigator
      clifm # Command-line file manager
      fff # Minimal terminal file manager
      fzf
      lf # Terminal file manager
      mc # Midnight Commander file manager
      nnn # Lightweight terminal file manager
      # ranger # Terminal file manager
      vifm # Vim-like terminal file manager
      xplr # Terminal file manager
      yazi # Modern terminal file manager
    ];
  };
}
