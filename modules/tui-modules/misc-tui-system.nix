{...}: {
  flake.nixosModules."misc-tui-system" = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      # ================================================================
      # TERMINAL / PRODUCTIVITY / SYSTEM TUI
      # ================================================================

      alsa-utils # ALSA audio mixer
      browsh # Terminal web browser
      calcurse # Calendar and task manager
      cointop # Cryptocurrency tracker
      newsraft # RSS reader
      pulsemixer # Audio mixer
      taskwarrior-tui # Task manager
      timewarrior # Time tracking
      tmux # Terminal multiplexer
      tuios # Terminal UI environment
      yewtube # YouTube terminal client
      zellij # Terminal multiplexer with modern UI
    ];
  };
}
