# homeModule: wayvibes-app-realm
{...}: {
  flake.homeModules = {
    "wayvibes-app-realm" = {
      pkgs,
      lib,
      ...
    }: let
      wayvibes = pkgs.stdenv.mkDerivation {
        pname = "wayvibes";
        version = "main";

        src = pkgs.fetchFromGitHub {
          owner = "sahaj-b";
          repo = "wayvibes";
          rev = "main";
          hash = "sha256-IcepGIoi5QqjYvnyNfkZ/d09/hTA5GpvHugmjvKh+MQ=";
        };

        nativeBuildInputs = [pkgs.gnumake pkgs.makeWrapper];
        buildInputs = [pkgs.nlohmann_json pkgs.libevdev pkgs.gcc pkgs.alsa-lib pkgs.libpulseaudio];

        buildPhase = ''
          make
        '';

        installPhase = ''
          mkdir -p $out/bin $out/share/wayvibes
          install -Dm755 wayvibes $out/bin/wayvibes
          cp -r soundpacks $out/share/wayvibes/
          wrapProgram $out/bin/wayvibes \
            --prefix LD_LIBRARY_PATH : ${
            pkgs.lib.makeLibraryPath [pkgs.alsa-lib pkgs.libpulseaudio]
          }
        '';

        meta = {
          description = "Wayland keyboard sound effects";
          homepage = "https://github.com/sahaj-b/wayvibes";
          license = lib.licenses.mit;
          platforms = lib.platforms.linux;
          mainProgram = "wayvibes";
        };
      };
    in {
      home.packages = [wayvibes];

      systemd.user.services.wayvibes = {
        Unit = {
          Description = "Wayvibes keyboard sound";
          After = ["pipewire.service" "graphical-session.target"];
          Wants = ["pipewire.service"];
          PartOf = ["graphical-session.target"];
        };

        Service = {
          Type = "simple";
          ExecStart = "${wayvibes}/bin/wayvibes \"${wayvibes}/share/wayvibes/soundpacks/Razer Green (Blackwidow Elite) - Akira\" -v 3";
          Restart = "on-failure";
          RestartSec = 3;
        };

        Install = {
          WantedBy = ["graphical-session.target"];
        };
      };
    };
  };
}
