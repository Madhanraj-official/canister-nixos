{...}: {
  flake.homeModules = {
    "fonts-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [

        # ─────────────────────────────────────────────────
        # App Specific
        # ─────────────────────────────────────────────────


        # craft-fonts
        # ─────────────────────────────────────────────────
        # UI / SANS-SERIF
        # ─────────────────────────────────────────────────

        inter
        noto-fonts
        liberation_ttf
        dejavu_fonts
        source-sans
        roboto
        lato
        open-sans
        ubuntu-classic
        cantarell-fonts

        # ─────────────────────────────────────────────────
        # SERIF
        # ─────────────────────────────────────────────────

        noto-fonts
        liberation_ttf
        dejavu_fonts
        source-serif
        roboto
        ibm-plex
        gentium
        libertine
        charis
        junicode

        # ─────────────────────────────────────────────────
        # MONOSPACE / CODING
        # ─────────────────────────────────────────────────

        nerd-fonts.jetbrains-mono
        nerd-fonts.fira-code
        nerd-fonts.hack
        nerd-fonts.caskaydia-cove
        nerd-fonts.inconsolata
        nerd-fonts.iosevka
        nerd-fonts.meslo-lg
        nerd-fonts.ubuntu-mono
        nerd-fonts.roboto-mono
        nerd-fonts.dejavu-sans-mono

        # ─────────────────────────────────────────────────
        # EMOJI / SYMBOLS
        # ─────────────────────────────────────────────────

        noto-fonts-color-emoji
        twemoji-color-font
        # symbola
        noto-fonts
      ];
    };
  };
}
