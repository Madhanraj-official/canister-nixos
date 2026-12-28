{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}: let
  version = "1.0.0";
in
  stdenvNoCC.mkDerivation {
    pname = "cyberpunk-grub-theme";
    inherit version;

    src = fetchFromGitHub {
      owner = "NayamAmarshe";
      repo = "Cyberpunk-GRUB-Theme";
      rev = "main";
      hash = "sha256-FcniTq9QBc2yapRL7rrqZbPE8dtVEzmPl3+7nNeF0bg=";
    };

    installPhase = ''
      runHook preInstall

      mkdir -p "$out"
      cp -r Cyberpunk/* "$out/"

      runHook postInstall
    '';

    meta = {
      description = "Cyberpunk theme for GRUB";
      homepage = "https://github.com/NayamAmarshe/Cyberpunk-GRUB-Theme";
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
    };
  }
