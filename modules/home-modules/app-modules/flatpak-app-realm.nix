{...}: {
  flake.homeModules = {
    "flatpak-app-realm" = {...}: {
      services.flatpak = {
        enable = true;

        remotes = [
          {
            name = "flathub";
            location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
          }
        ];

        packages = [
          "com.rustdesk.RustDesk"
          "ai.lmstudio.lm-studio"
          "com.opera.opera-gx"
          "eu.betterbird.Betterbird"
        ];
      };
    };
  };
}
