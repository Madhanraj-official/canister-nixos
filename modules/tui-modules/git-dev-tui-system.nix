{...}: {
  flake.nixosModules."git-dev-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # TERMINAL / TUI DEVELOPMENT TOOLS
      # ================================================================

      ctop # Container monitoring
      dive # Container image explorer
      git-interactive-rebase-tool # Interactive Git rebase
      gitui # Terminal Git interface
      k9s # Kubernetes terminal interface
      lazycommit # Git commit assistant
      lazydocker # Docker terminal interface
      lazyjj # Jujutsu terminal interface
      lazygit # Git terminal interface
      lazynpm # NPM terminal interface
      lazyssh # SSH terminal interface
      lazysql # Database terminal interface
      lazyworktree # Git worktree manager
      oxker # Docker management TUI
      tig # Git history viewer
    ];
  };
}
