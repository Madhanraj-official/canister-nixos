{...}: {
  flake.homeModules = {
    "browser-app-realm" = {
      pkgs,
      inputs,
      ...
    }: {
      home.packages = with pkgs;
        [
          # ============================================================
          # BLINK / CHROMIUM
          # ============================================================

          chromium # Chromium
          google-chrome # Google Chrome
          brave # Brave
          vivaldi # Vivaldi
          microsoft-edge # Edge Browser

          # ============================================================
          # GECKO
          # ============================================================

          firefox # Firefox
          librewolf # LibreWolf
          tor-browser # Tor Browser

          # ============================================================
          # QTWEBENGINE / BLINK
          # ============================================================

          # qutebrowser # Keyboard-focused browser
          kdePackages.falkon # Falkon

          # ============================================================
          # WEBKIT
          # ============================================================

          epiphany # GNOME Web / Epiphany

          # ============================================================
          # GOANNA
          # ============================================================

          # palemoon-bin # Pale Moon

          # ============================================================
          # LADYBIRD
          # ============================================================

          # ladybird # Ladybird

          # ============================================================
          # Netsurf
          # ============================================================

          netsurf-browser

          # ============================================================
          # Dev Testing Browser
          # ============================================================

          # polyphone
        ]
        ++ [
          inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default #helium browser
        ];
    };
  };
}
