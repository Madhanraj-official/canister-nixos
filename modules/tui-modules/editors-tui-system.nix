{...}: {
  flake.nixosModules."editors-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # TERMINAL / TEXT EDITORS
      # ================================================================

      emacs # Extensible text editor
      helix # Modal text editor
      joe # Terminal text editor
      kakoune # Modal text editor
      mg # Emacs-like text editor
      micro # Modern terminal text editor
      nano # Simple terminal text editor
      neovim # Vim-based terminal editor
      vim # Classic terminal editor
      vis # Modal terminal editor
    ];
  };
}
