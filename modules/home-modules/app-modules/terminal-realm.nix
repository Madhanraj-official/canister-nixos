{...}: {
  flake.homeModules = {
    "ghosty-terminal-realm" = {...}: {
      programs.ghostty = {
        enable = true;
        enableZshIntegration = true;

        settings = {
          # --- Font ---
          # font-family = "JetBrainsMono Nerd Font";
          # font-size = 11;
          font-thicken = true;

          # --- Window & Transparency ---
          window-decoration = false;
          gtk-tabs-location = "hidden";
          background-opacity = 0.85;
          background-blur-radius = 20;
          window-padding-x = 14;
          window-padding-y = 14;

          # --- Cursor & Scrolling ---
          cursor-style = "block";
          cursor-style-blink = false;
          scrollback-limit = 10000;

          # --- Catppuccin Mocha ---
          # background = "1e1e2e";
          # foreground = "cdd6f4";
          # selection-background = "f5e0dc";
          # selection-foreground = "1e1e2e";
          # cursor-color = "f5e0dc";
          # cursor-text = "1e1e2e";

          # palette = [
          #   "0=#45475a"
          #   "1=#f38ba8"
          #   "2=#a6e3a1"
          #   "3=#f9e2af"
          #   "4=#89b4fa"
          #   "5=#f5c2e7"
          #   "6=#94e2d5"
          #   "7=#bac2de"
          #   "8=#585b70"
          #   "9=#f38ba8"
          #   "10=#a6e3a1"
          #   "11=#f9e2af"
          #   "12=#89b4fa"
          #   "13=#cba6f7"
          #   "14=#94e2d5"
          #   "15=#a6adc8"
          # ];

          # --- Tmux-style Leader ---
          # Ctrl+b is the leader.

          keybind = [
            # Window / Surface management
            "ctrl+b>c=new_window"
            "ctrl+b>x=close_surface"

            # Splits
            "ctrl+b>shift+5=new_split:right"
            "ctrl+b>shift+apostrophe=new_split:down"

            # Pane navigation (Vim-style)
            "ctrl+b>h=goto_split:left"
            "ctrl+b>j=goto_split:bottom"
            "ctrl+b>k=goto_split:top"
            "ctrl+b>l=goto_split:right"

            # Tabs
            "ctrl+b>n=next_tab"
            "ctrl+b>p=previous_tab"
            "ctrl+b>t=new_tab"

            # Zoom
            "ctrl+b>z=toggle_split_zoom"

            # Font scaling
            "ctrl+equal=increase_font_size:1"
            "ctrl+minus=decrease_font_size:1"
            "ctrl+0=reset_font_size"
          ];
        };
      };
    };
  };
}
